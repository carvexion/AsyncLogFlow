#include "xmllogparser.h"
#include <QFile>
#include <QBuffer>

XmlLogParser::XmlLogParser(QObject *parent)
    : ILogParser(parent)
{
}

LogEntry XmlLogParser::parseElement(QXmlStreamReader &xml) const
{
    LogEntry entry;

    while(true)
    {
        xml.readNext();

        if(xml.isEndElement() && xml.name() == "log")
            break;

        if(!xml.isStartElement())
            continue;

        if(xml.name() == "timestamp")
        {
            entry.timestamp =
                QDateTime::fromString(
                    xml.readElementText(),
                    Qt::ISODate);
        }

        else if(xml.name() == "level")
        {
            entry.level = xml.readElementText();
        }

        else if(xml.name() == "message")
        {
            entry.message = xml.readElementText();
        }
    }

    entry.isValid =
        entry.timestamp.isValid()
        && !entry.level.isEmpty()
        && !entry.message.isEmpty();

    return entry;
}

QVector<LogEntry> XmlLogParser::parse(const QByteArray &data)
{
    QVector<LogEntry> results;

    if(data.isEmpty())
    {
        qWarning() << "XML file is empty";

        return {};
    }

    QBuffer buffer;

    buffer.setData(data);

    if(!buffer.open(QIODevice::ReadOnly))
    {
        qWarning() << "Cannot open XML buffer!";

        return results;
    }

    QXmlStreamReader xml(&buffer);

    qint64 totalSize = buffer.size();

    while(!xml.atEnd())
    {
        xml.readNext();

        if(xml.isStartElement() && xml.name() == "log")
        {
            const auto entry = parseElement(xml);

            if(entry.isValid)
                results.append(std::move(entry));
        }

        qint64 currentSize = buffer.pos();

        int progressValue = 0;

        if(totalSize > 0)
        {
            progressValue = static_cast<int>((currentSize * 100) / totalSize);

            emit progress(progressValue);
        }
    }

    if(xml.hasError())
    {
        qWarning() << "Xml parse error: " << xml.errorString();

        return results;
    }

    return results;
}

QString XmlLogParser::name() const
{
    return "XML";
}

QString XmlLogParser::extension() const
{
    return "xml";
}