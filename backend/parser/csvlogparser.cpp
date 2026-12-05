#include "csvlogparser.h"
#include <QTextStream>

CsvLogParser::CsvLogParser(QObject *parent)
    : ILogParser(parent)
{
}

bool CsvLogParser::isValidHeader(const QStringList &headers) const
{
    QStringList normalizeHeaders;
    for(const QString &header : headers)
        normalizeHeaders.append(header.trimmed().toLower());
    return normalizeHeaders.contains("timestamp")
           && normalizeHeaders.contains("level")
           && normalizeHeaders.contains("message");
}

QVector<LogEntry> CsvLogParser::parse(QIODevice& device)
{
    if(!device.isOpen() && !device.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qWarning() << "Error CSV parser can't open the file!";
        return {};
    }
    if(!device.isSequential() && device.size() == 0)
    {
        qWarning() << "Error can't parse an empty file!";
        return {};
    }

    const qint64 totalEntries = qMax<qint64>(0, countLines(device) - 1);
    qint64 parsed = 0;
    emit counts(0, totalEntries);


    QVector<LogEntry> results;
    QTextStream in(&device);
    QString rawLine;
    QStringList header;
    bool isHeaderParsed = false;
    qint64 total = device.size();
    int lastProgress = -1;
    ColumnIndices cols;

    while(in.readLineInto(&rawLine))
    {
        if(isCancelled()) break;
        if(rawLine.trimmed().isEmpty())
        {
            continue;
        }
        if(!isHeaderParsed)
        {
            bool headerOk = false;
            header = splitCsvLine(rawLine, &headerOk);
            if(!headerOk || !isValidHeader(header))
            {
                qWarning() << "Invalid CSV header!";
                return {};
            }
            isHeaderParsed = true;
            auto findColumn = [&header](QLatin1StringView name) -> int
            {
                for(int i = 0; i < header.size(); ++i)
                {
                    if(header.at(i).trimmed().compare(name, Qt::CaseInsensitive) == 0)
                        return i;
                }
                return -1;
            };

            cols.timestamp = findColumn(QLatin1StringView("timestamp"));
            cols.level = findColumn(QLatin1StringView("level"));
            cols.source = findColumn(QLatin1StringView("source"));
            cols.message = findColumn(QLatin1StringView("message"));
            cols.totalHeaders = header.size();
        }

        else
        {
            LogEntry entry = parseLine(rawLine, cols);
            if(entry.isValid)
            {
                results.append(std::move(entry));
                if(++parsed % 500 == 0)
                    emit counts(parsed, totalEntries);
            }
        }
        if(total > 0)
        {
            qint64 current = device.pos();
            int value = static_cast<int>((current * 100) / total);
            if(lastProgress != value)
            {
                lastProgress = value;
                emit progress(value);
            }
        }
    }
    if(!isCancelled() && lastProgress < 100)
        emit progress(100);
    emit counts(results.size(), results.size());
    return results;
}

LogEntry CsvLogParser::parseLine(const QString &line, const ColumnIndices& cols) const
{
    LogEntry entry;
    bool ok = false;
    const QStringList parts = splitCsvLine(line, &ok);

    if(!ok)
    {
        entry.isValid = false;
        return entry;
    }

    auto getValue = [&parts](int index) -> QString
    {
        if(index < 0 || index >= parts.size())
            return {};
        return parts.at(index).trimmed();
    };

    const QString timestampValue = getValue(cols.timestamp);
    const QString levelValue = getValue(cols.level);
    const QString sourceValue = getValue(cols.source);
    QString messageValue;

    if(cols.message  >= 0 && cols.message < parts.size())
    {
        if(cols.message == cols.totalHeaders - 1 && parts.size() > cols.totalHeaders)
        {
            QStringList messageParts;
            messageParts.reserve(parts.size() - cols.message);
            for(int i = cols.message; i < parts.size(); ++i)
                messageParts.append(parts.at(i).trimmed());
            messageValue = messageParts.join(QStringLiteral(", "));
        }
        else
        {
            messageValue = getValue(cols.message);
        }
    }
    entry.timestamp = QDateTime::fromString(timestampValue, Qt::ISODate);
    entry.level = levelValue.isEmpty() ? QStringLiteral("undefined") : levelValue;
    entry.source = sourceValue.isEmpty() ? QStringLiteral("undefined") : sourceValue;
    entry.message = messageValue.isEmpty() ? QStringLiteral("undefined") : messageValue;
    entry.isValid = true;
    return entry;
}

QString CsvLogParser::name() const
{
    return QStringLiteral("CSV");
}

QString CsvLogParser::extension() const
{
    return QStringLiteral("csv");
}

QStringList CsvLogParser::splitCsvLine(const QString &line, bool *ok) const
{
    QStringList columns;
    QString current;

    bool insideQuotes = false;
    bool quoted = false;
    bool closed = false;
    if(ok)
        *ok = true;

    for(qsizetype i = 0; i < line.size(); ++i)
    {
        const QChar ch = line.at(i);
        if(insideQuotes)
        {
            if(ch == '"')
            {
                if(insideQuotes && i + 1 < line.size() && line.at(i + 1) == '"')
                {
                    current += '"';
                    ++i;
                    continue;
                }
                else
                {
                    insideQuotes = false;
                    closed = true;
                }
            }
            else
            {
                current += ch;
            }
            continue;
        }
        if(ch == ',')
        {
            columns.append(quoted ? current : current.trimmed());
            current.clear();
            quoted = false;
            closed = false;
            continue;
        }
        if(closed)
        {
            if(!ch.isSpace() && ok)
                *ok = false;
            continue;
        }
        if(ch == '"')
        {
            if(current.trimmed().isEmpty())
            {
                current.clear();
                insideQuotes = true;
                quoted = true;
            }
            else
            {
                if(ok)
                    *ok = false;
                current += ch;
            }
            continue;
        }
        current += ch;
    }

    if(insideQuotes && ok)
        *ok = false;

    columns.append(quoted ? current : current.trimmed());
    return columns;
}