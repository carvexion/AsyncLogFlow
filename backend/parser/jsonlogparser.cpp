#include "jsonlogparser.h"
#include <QJsonParseError>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonArray>

JsonLogParser::JsonLogParser(QObject * parent)
    : ILogParser(parent)
{
}

bool JsonLogParser::isValidObject(const QJsonObject &object) const
{
    return object.contains("timestamp")
        && object.contains("level")
        && object.contains("message");
}

QVector<LogEntry> JsonLogParser::parse(const QByteArray &data)
{
    QVector<LogEntry> results;

    QJsonParseError error;

    QJsonDocument document =
        QJsonDocument::fromJson(data, &error);

    if(error.error != QJsonParseError::NoError)
    {
        qWarning() << "JSON parse error: " << error.errorString();

        return {};
    }

    if(document.isNull())
    {
        qWarning() << "JSON document is null";

        return {};
    }

    if(document.isObject())
    {
        const auto entry = parseLine(document.object());

        if(entry.isValid)
        {
            results.append(entry);
        }

        emit progress(100);
    }

    else if(document.isArray())
    {
        QJsonArray array = document.array();

        if(array.isEmpty())
        {
            qWarning() << "JSON is empty";

            return {};
        }

        int total = array.size();

        int current = 0;

        results.reserve(array.size());

        for(const QJsonValue &value : std::as_const(array))
        {
            if(!value.isObject())
            {
                continue;
            }

            const auto entry = parseLine(value.toObject());

            if(entry.isValid)
                results.append(entry);

            current++;

            int valueProgress = (current * 100) / total;

            emit progress(valueProgress);
        }
    }

    return results;
}

LogEntry JsonLogParser::parseLine(const QJsonObject &object) const
{
    LogEntry entry;

    if(!isValidObject(object))
        return entry;

    entry.timestamp =
        QDateTime::fromString(
        object.value("timestamp").toString(),
        Qt::ISODate);

    entry.level = object.value("level").toString();

    entry.message = object.value("message").toString();

    entry.isValid = entry.timestamp.isValid() &&
                    !entry.level.isEmpty() &&
                    !entry.message.isEmpty();

    return entry;
}

QString JsonLogParser::name() const
{
    return "JSON";
}

QString JsonLogParser::extension() const
{
    return "json";
}