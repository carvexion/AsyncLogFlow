#include "logparsermanager.h"
#include <QFileInfo>
#include <QIODevice>

LogParserManager::LogParserManager(QObject *parent)
    : QObject(parent),
    parsers {&csv, &json, &regex, &xml}
{
    for(auto *parser : parsers)
    {
        connect(parser, &ILogParser::progress,
                this,
                &LogParserManager::progress);

        connect(parser, &ILogParser::counts,
                this, &LogParserManager::counts);
    }
}

QVector<LogEntry> LogParserManager::parse(const QString& path,QIODevice& device,const QString& format)
{
    QFileInfo info(path);
    const QString ext = info.suffix().toLower();
    const QString targetFormat = format.trimmed().toUpper();
    const bool isAuto = targetFormat.isEmpty() || targetFormat == QStringLiteral("AUTO DETECT");
    for(ILogParser *parser : std::as_const(parsers))
    {
        const bool matches = (isAuto && parser->extension().toLower() == ext) || (!isAuto && parser->name().toUpper() == targetFormat);
        if(matches)
        {
            qDebug() << "Selected parser: " << parser->name().toUpper();
            if(!device.isSequential()) device.seek(0);
            auto logs = parser->parse(device);
            if(logs.isEmpty())
                qWarning() << parser->name() << "returned empty results";
            qDebug() << "Parsed logs: " << logs.size();
            return logs;
        }
    }

    emit operationStatus("Unsupported file format! ❌");
    qWarning() << "No parser found for extension. Target: " << targetFormat << ", Extension: " << ext;
    return {};
}


void LogParserManager::setCancelFlag(const std::atomic<bool>* flag)
{
    for(ILogParser* parser : std::as_const(parsers))
        parser->setCancelFlag(flag);
}