#include "csvlogparser.h"

CsvLogParser::CsvLogParser(QObject *parent)
    : ILogParser(parent)
{
}

bool CsvLogParser::isValidHeader(const QStringList &headers) const
{
    return headers.contains("timestamp")
        && headers.contains("level")
        && headers.contains("message");
}

QVector<LogEntry> CsvLogParser::parse(const QByteArray &data)
{
    QVector<LogEntry> results;

    QString text = QString::fromUtf8(data);

    QStringList lines = text.split('\n', Qt::SkipEmptyParts);

    if(lines.isEmpty())
    {
        qWarning() << ("CSV file is empty");

        return {};
    }

    QStringList header = splitCsvLine(lines.first());

    if(!isValidHeader(header))
    {
        qWarning() << "Invalid CSV header";

        return {};
    }

    lines.removeFirst();

    results.reserve(lines.size());

    int current = 0;

    int total = lines.size();

    for(const QString &line : std::as_const(lines))
    {
        LogEntry entry = parseLine(line);

        if(entry.isValid)
            results.append(entry);

        current++;

        int value = (current * 100) / total;

        emit progress(value);
    }

    return results;
}

LogEntry CsvLogParser::parseLine(const QString &line) const
{
    LogEntry entry;

    QStringList parts = splitCsvLine(line);

    if(parts.size() < 3)
        return entry;

    entry.timestamp = QDateTime::fromString(parts.at(0), Qt::ISODate);

    entry.level = parts.at(1).trimmed();

    entry.message = parts.at(2).trimmed();

    entry.isValid =
        entry.timestamp.isValid()
        && !entry.level.isEmpty()
        && !entry.message.isEmpty();

    return entry;
}

QString CsvLogParser::name() const
{
    return "CSV";
}

QString CsvLogParser::extension() const
{
    return "csv";
}

QStringList CsvLogParser::splitCsvLine(const QString &line) const
{
    QStringList columns;

    QString current;

    bool insideQuotes = false;

    for(QChar ch : line)
    {
        if(ch == '"')
        {
            insideQuotes = !insideQuotes;
            continue;
        }

        if(ch == ',' && !insideQuotes)
        {
            columns.append(current.trimmed());
            current.clear();
        }

        else
        {
            current += ch;
        }
    }

    columns.append(current.trimmed());

    return columns;
}