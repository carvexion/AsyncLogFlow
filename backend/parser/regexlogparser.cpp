#include "regexlogparser.h"
#include <QDebug>
#include <QIODevice>
#include <QFile>
#include <QRegularExpression>
#include <QRegularExpressionMatch>
#include <utility>

RegexLogParser::RegexLogParser(QObject *parent)
    : ILogParser(parent)
{
}

QVector<LogEntry> RegexLogParser::parse(const QByteArray &data)
{
    QVector<LogEntry> results;

    QString text = QString::fromUtf8(data);

    QStringList lines = text.split('\n', Qt::SkipEmptyParts);

    if(lines.isEmpty())
    {
        qWarning() << "Regex log file is empty";

        return {};
    }

    int total = lines.size();

    int current = 0;

    results.reserve(total);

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

LogEntry RegexLogParser::parseLine(const QString &line) const
{
    LogEntry entry;

    static const QRegularExpression regex(
    R"(^(\d{4}-\d{2}-\d{2}[T ]\d{2}:\d{2}:\d{2})\s(INFO|ERROR|WARNING)\s(.+)$)");

    QRegularExpressionMatch match = regex.match(line);

    if(match.hasMatch())
    {
        const auto timestamp = match.captured(1);

        const auto level = match.captured(2);

        const auto message = match.captured(3);

        entry.timestamp = QDateTime::fromString(timestamp, Qt::ISODate);

        entry.level = level;

        entry.message = message;

        entry.isValid =
            entry.timestamp.isValid() &&
            !entry.level.isEmpty() &&
            !entry.message.isEmpty();
    }

    return entry;
}

QString RegexLogParser::name() const
{
    return "REGEX";
}

QString RegexLogParser::extension() const
{
    return "log";
}