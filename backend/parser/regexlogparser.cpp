#include "regexlogparser.h"
#include <QDebug>
#include <QRegularExpression>
#include <QRegularExpressionMatch>
#include <QStringView>
#include <QTextStream>
#include <utility>

RegexLogParser::RegexLogParser(QObject *parent)
    : ILogParser(parent)
{}

QVector<LogEntry> RegexLogParser::parse(QIODevice &device)
{
    if(!device.isOpen() && !device.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qWarning() << "Regex log file not opened!\n";
        return {};
    }
    if(!device.isSequential() && device.size() == 0)
    {
        qWarning() << "Regex log file is empty!\n";
        return {};
    }

    QVector<LogEntry> results;
    qint64 totalBytes = device.size();
    QTextStream in(&device);
    QString rawLine;
    int lastProgress = -1;
    int value = -1;

    while(in.readLineInto(&rawLine))
    {
        QStringView line = QStringView(rawLine).trimmed();
        if(!line.isEmpty())
        {
            LogEntry entry = parseLine(line);
            if(entry.isValid)
                results.append(std::move(entry));
        }
        else if(line.isEmpty())
        {
            qWarning() << "byte offset: " << device.pos() << ", is empty.\n";
        }

        if(totalBytes > 0)
        {
            value = static_cast<int>((device.pos() * 100) / totalBytes);
            if(value != lastProgress)
            {
                lastProgress = value;
                emit progress(value);
            }
        }
    }

    if(lastProgress < 100) emit progress(100);
    return results;
}

LogEntry RegexLogParser::parseLine(QStringView line) const
{
    LogEntry entry;
    static const QRegularExpression regex (
        QStringLiteral(
            R"(^(\d{4}-\d{2}-\d{2}[T ]\d{2}:\d{2}:\d{2})\s+(?:(\S+)\s+)?(TRACE|DEBUG|INFO|WARN(?:ING)?|ERROR|FATAL)\s+(.+)$)"),
        QRegularExpression::CaseInsensitiveOption);
    QRegularExpressionMatch match = regex.matchView(line);

    if(!match.hasMatch()) return entry;

    QString source = match.captured(2);
    if(source.isEmpty())
        source = QStringLiteral("undefined");

    QString level = match.captured(3).toUpper();
    if(level == QLatin1String("WARN"))
        level = QStringLiteral("WARNING");

    entry.timestamp = QDateTime::fromString(match.captured(1), Qt::ISODate);
    entry.source = source;
    entry.level = level;
    entry.message = match.captured(4);
    entry.isValid = entry.timestamp.isValid() && !entry.message.isEmpty();
    return entry;
}


QString RegexLogParser::name() const
{
    return QStringLiteral("REGEX");
}

QString RegexLogParser::extension() const
{
    return QStringLiteral("log");
}