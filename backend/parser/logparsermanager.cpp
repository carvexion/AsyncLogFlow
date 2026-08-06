#include "logparsermanager.h"
#include <QFileInfo>

LogParserManager::LogParserManager(QObject *parent)
    : QObject(parent),
    parsers {&csv, &json, &regex, &xml}
{
    for(auto *parser : parsers)
    {
        connect(parser, &ILogParser::progress,
            this,
            &LogParserManager::progress);
    }
}

QVector<LogEntry> LogParserManager::parse(const QString &path, const QByteArray &data)
{
    QFileInfo info(path);

    const QString ext = info.suffix().toLower();

    for(ILogParser *parser : std::as_const(parsers))
    {
        if(parser->extension() == ext)
        {
            qDebug() << "Selected parser: " << parser->name();

            auto logs = parser->parse(data);

            if(logs.isEmpty())
            {
                qWarning()
                    << parser->name()
                    << "returned empty results";
            }

            qDebug() << "Parsed logs: " << logs.size();

            return logs;
        }
    }

    emit operationStatus("Unsupported file format! ❌");

    qWarning() << "No parser found for extension: " << ext;

    return {};
}