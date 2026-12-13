#include "xmllogparser.h"

XmlLogParser::XmlLogParser(QObject *parent)
    : ILogParser(parent)
{}

LogEntry XmlLogParser::parseElement(QXmlStreamReader &xml) const
{
    LogEntry entry;

    while(!xml.atEnd())
    {
        xml.readNext();
        if(xml.isEndElement() && xml.name() == QLatin1StringView("log"))
            break;
        if(!xml.isStartElement())
            continue;
        if(xml.name() == QLatin1StringView("timestamp"))
            entry.timestamp = QDateTime::fromString(xml.readElementText(),Qt::ISODate);
        else if(xml.name() == QLatin1StringView("source"))
            entry.source = xml.readElementText();
        else if(xml.name() == QLatin1StringView("level"))
            entry.level = xml.readElementText();
        else if(xml.name() == QLatin1StringView("message"))
            entry.message = xml.readElementText();
    }
    if(entry.source.isEmpty())
        entry.source = QStringLiteral("undefined");
    entry.isValid = entry.timestamp.isValid() && !entry.level.isEmpty() && !entry.message.isEmpty();
    return entry;
}

QVector<LogEntry> XmlLogParser::parse(QIODevice& device)
{
    QVector<LogEntry> results;
    if(!device.isOpen() && !device.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qWarning() << "Error can't open xml file!";
        return {};
    }

    if(!device.isSequential() && device.size() == 0)
        return {};

    const qint64 totalEntries = countLogs(device);
    qint64 parsed = 0;
    emit counts(0, totalEntries);

    QXmlStreamReader xml(&device);
    qint64 totalSize = device.size();
    int lastProgress = -1;

    while(!xml.atEnd())
    {
        if(isCancelled()) break;

        xml.readNext();
        if(xml.isStartElement() && xml.name() == QLatin1StringView("log"))
        {
            auto entry = parseElement(xml);
            if(entry.isValid)
            {
                results.append(std::move(entry));
                if(++parsed % 500 == 0)
                    emit counts(parsed, totalEntries);
            }
        }

        qint64 currentSize = device.pos();
        int progressValue = 0;

        if(totalSize > 0)
        {
            progressValue = static_cast<int>((currentSize * 100) / totalSize);
            if(progressValue != lastProgress)
            {
                lastProgress = progressValue;
                emit progress(progressValue);
            }
        }
    }

    if(!isCancelled() && lastProgress < 100)
        emit progress(100);
    emit counts(results.size(), results.size());

    if(xml.hasError())
    {
        qWarning() << "Xml parse error: " << xml.errorString();
        return results;
    }
    return results;
}


qint64 XmlLogParser::countLogs(QIODevice &device) const
{
    if(device.isSequential())
        return 0;

    const qint64 startPos = device.pos();
    qint64 count = 0;

    QXmlStreamReader reader(&device);
    while(!reader.atEnd())
    {
        if(reader.readNext() == QXmlStreamReader::StartElement
            && reader.name() == QLatin1StringView("log"))
            count++;
    }

    device.seek(startPos);
    return count;
}


QString XmlLogParser::name() const
{
    return QStringLiteral("XML");
}


QString XmlLogParser::extension() const
{
    return QStringLiteral("xml");
}