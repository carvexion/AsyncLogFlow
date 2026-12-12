#include "jsonlogparser.h"
#include <QJsonParseError>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonArray>
#include <QTextStream>
#include <QIODevice>
#include <cctype>

JsonLogParser::JsonLogParser(QObject * parent)
    : ILogParser(parent)
{}

bool JsonLogParser::isValidObject(const QJsonObject &object) const
{
    return object.contains(QStringLiteral("timestamp"))
    && object.contains(QStringLiteral("level"))
        && object.contains(QStringLiteral("message"));
}

QVector<LogEntry> JsonLogParser::parse(QIODevice& device)
{
    if(!device.isOpen() && !device.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qWarning() << "Error can't open json file!";
        return {};
    }
    if(!device.isSequential() && device.size() == 0)
    {
        qWarning() << "Json file can't be empty!";
        return {};
    }

    QVector<LogEntry> results;
    QByteArray format = device.peek(64);
    char firstChar = '\0';

    for(const auto byte : std::as_const(format))
    {
        if(std::isspace(static_cast<unsigned char>(byte)))
            continue;
        else
        {
            firstChar = byte;
            break;
        }
    }

    if(firstChar == '[')
    {
        if(!device.isSequential() && device.size() > 100 * 1024 * 1024)
        {
            qWarning() << "JSON file exceeds the 100MB limit!";
            return {};
        }
        QByteArray data = device.readAll();
        QJsonParseError error;
        QJsonDocument document = QJsonDocument::fromJson(data, &error);
        if(error.error != QJsonParseError::NoError)
        {
            qWarning() << "Error when parsing a json file: " << error.errorString();
            return {};
        }
        if(document.isNull())
        {
            qWarning() << "Json file is empty!";
            return {};
        }
        else if(document.isArray())
        {
            QJsonArray array = document.array();
            if(array.isEmpty())
            {
                qWarning() << "Json array is empty!";
                return {};
            }
            qsizetype total = array.size();
            qint64 parsed = 0;
            qsizetype current = 0;
            int lastProgress = -1;
            results.reserve(array.size());
            emit counts(0, total);


            for(const QJsonValue& value : std::as_const(array))
            {
                if(isCancelled()) break;
                if(value.isObject())
                {
                    auto entry = parseLine(value.toObject());
                    if(entry.isValid)
                    {
                        results.append(std::move(entry));
                        if(++parsed % 500 == 0)
                            emit counts(parsed, total);
                    }
                }

                current++;

                int valueProgress = (static_cast<qint64>(current) * 100) / total;
                if(valueProgress != lastProgress)
                {
                    lastProgress = valueProgress;
                    emit progress(valueProgress);
                }
            }
            if(!isCancelled() && lastProgress < 100)
                emit progress(100);
            emit counts(results.size(), results.size());
        }
        return results;
    }

    else if(firstChar == '{')
    {
        const qint64 totalEntries = countLines(device);
        if(!device.isSequential())
            device.seek(0);

        qint64 parsed = 0;
        emit counts(0, totalEntries);

        QTextStream in(&device);
        QString rawLine;
        QJsonParseError error;
        const qint64 totalBytes = device.size();
        int lastProgress = -1;

        while(in.readLineInto(&rawLine))
        {
            if(isCancelled()) break;

            QStringView trimmed = QStringView(rawLine).trimmed();
            if(trimmed.isEmpty())
                continue;

            const QByteArray data = trimmed.toUtf8();
            QJsonDocument document = QJsonDocument::fromJson(data, &error);
            if(error.error == QJsonParseError::NoError && document.isObject())
            {
                auto entry = parseLine(document.object());
                if(entry.isValid)
                {
                    results.append(std::move(entry));
                    if(++parsed % 500 == 0)
                        emit counts(parsed, totalEntries);
                }
            }
            else
                qWarning() << "Error when parse json file: " << error.errorString();

            if(totalBytes > 0)
            {
                int value = static_cast<int>((device.pos() * 100) / totalBytes);
                if(value != lastProgress)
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
    qWarning() << "Unsupported JSON start character: " << firstChar;
    return {};
}


LogEntry JsonLogParser::parseLine(const QJsonObject &object) const
{
    LogEntry entry;
    if(!isValidObject(object))
        return entry;
    entry.timestamp = QDateTime::fromString( object.value(QStringLiteral("timestamp")).toString(), Qt::ISODate);
    const QString source = object.value(QStringLiteral("source")).toString();
    entry.source = source.isEmpty() ? QStringLiteral("undefined") : source;
    entry.level = object.value(QStringLiteral("level")).toString();
    entry.message = object.value(QStringLiteral("message")).toString();
    entry.isValid = entry.timestamp.isValid() && !entry.level.isEmpty() && !entry.message.isEmpty();
    return entry;
}


QString JsonLogParser::name() const
{
    return QStringLiteral("JSON");
}


QString JsonLogParser::extension() const
{
    return QStringLiteral("json");
}