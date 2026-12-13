#include <QTest>
#include <memory>
#include <QBuffer>
#include <atomic>
#include <QSignalSpy>
#include <QFile>
#include "parser/xmllogparser.h"

class XmlParserTest : public QObject
{
    Q_OBJECT

private:
    std::unique_ptr<XmlLogParser> parser;
    QVector<LogEntry> parseData(const QByteArray &data)
    {
        QBuffer file;
        file.setData(data);
        file.open(QIODevice::ReadOnly | QIODevice::Text);
        return parser->parse(file);
    }

    QByteArray xmlLog(const QByteArray& level = "INFO",
                      const QByteArray& message = "ok",
                      const QByteArray& extra = "")
    {
        return "<log><timestamp>2026-12-09T10:00:00</timestamp>"
               "<level>" + level + "</level>"
                         "<message>" + message + "</message>" + extra + "</log>";
    }

    QByteArray logs(const QByteArray& body)
    {
        return "<logs>" + body + "</logs>";
    }

private slots:
    void init(){parser = std::make_unique<XmlLogParser>();}
    void cleanup(){parser.reset();}

    void normalWithSource()
    {
        const auto result = parseData(logs(xmlLog("INFO","started","<source>app</source>")));

        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].timestamp, QDateTime::fromString("2026-12-09T10:00:00", Qt::ISODate));
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("started"));
    }

    void sourceMissingUnefined()
    {
        const auto result = parseData(logs(xmlLog()));
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].source, QString("undefined"));
    }

    void severalLogs()
    {
        const auto result = parseData(logs(xmlLog("INFO","first")
                                           + xmlLog("WARN","second")
                                           + xmlLog("ERROR","third")));
        QCOMPARE(result.size(), 3);
        QCOMPARE(result[0].message, QString("first"));
        QCOMPARE(result[1].message, QString("second"));
        QCOMPARE(result[2].message, QString("third"));
    }

    void xmlDeclaration()
    {
        const auto result = parseData(R"(<?xml version="1.0" encoding="UTF-8"?>)" + logs(xmlLog()));
        QCOMPARE(result.size(), 1);
    }

    void prettyPrinted()
    {
        const auto result = parseData(R"(<logs>
                                            <log>
                                                <timestamp>2026-12-09T10:00:00</timestamp>
                                                <level>INFO</level>
                                                <source>app</source>
                                                <message>pretty</message>
                                            </log>
                                        </logs>)");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("pretty"));
        QCOMPARE(result[0].source, QString("app"));
    }

    void emptyFile()
    {
        QVERIFY(parseData("").isEmpty());
    }

    void noLogElements()
    {
        QVERIFY(parseData("<logs></logs>").isEmpty());
    }

    void missingRequiredField()
    {
        const QByteArray noLevel = "<log><timestamp>2026-12-09T10:00:00</timestamp>"
                                   "<message>no level</message></log>";
        const auto result = parseData(logs(noLevel + xmlLog("INFO","good")));

        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("good"));
    }

    void badTimestampOrEmptyMessage()
    {
        const QByteArray badTimestamp = "<log><timestamp>nope</timestamp>"
                                        "<level>INFO</level><message>x</message></log>";
        const auto result = parseData(logs(badTimestamp
                                      + xmlLog("INFO","")
                                      + xmlLog("INFO","good")));
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("good"));
    }

    void extraElements()
    {
        const auto result = parseData(logs(xmlLog("INFO","ok","<host>srv1</host>")));
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("ok"));
    }

    void enitiesDecoded()
    {
        const auto result = parseData(logs(xmlLog("INFO","a &amp; b &lt; c")));
        QCOMPARE(result.size(), 1);
        QVERIFY(result[0].message == "a & b < c");
    }

    void brokenXml()
    {
        const auto result = parseData("<logs>" + xmlLog("INFO","first")
                                      + "<log><timestamp>2026");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("first"));
    }

    void tagsAresCaseSensitive()
    {
        const auto result = parseData("<LOGS><LOG><TIMESTAMP>2026-12-09T10:00:00</TIMESTAMP>"
                                      "<LEVEL>INFO</LEVEL><MESSAGE>x</MESSAGE></LOG></LOGS>");
        QVERIFY(result.isEmpty());
    }

    void unicode()
    {
        const QByteArray text = "привет мир";
        const auto result = parseData(logs(xmlLog("INFO", text)));
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString::fromUtf8(text));
    }

    void parseOpenClosedDevice()
    {
        QBuffer file;
        file.setData(logs(xmlLog()));
        QCOMPARE(parser->parse(file).size(),  1);
    }

    void missingFile()
    {
        QFile file("/no/such/file.xml");
        QVERIFY(parser->parse(file).isEmpty());
    }

    void countsReportTotal()
    {
        QSignalSpy countSpy(parser.get(), &XmlLogParser::counts);
        QVERIFY(countSpy.isValid());

        parseData(logs(xmlLog("INFO","a") + xmlLog("INFO","") + xmlLog("INFO","c")));

        QCOMPARE(countSpy.first().at(1).toLongLong(), qint64(3));
        QCOMPARE(countSpy.last().at(0).toLongLong(), qint64(2));
        QCOMPARE(countSpy.last().at(1).toLongLong(), qint64(2));
    }

    void progressEndsAt100()
    {
        QSignalSpy progressSpy(parser.get(), &XmlLogParser::progress);
        QVERIFY(progressSpy.isValid());

        parseData(logs(xmlLog()));

        QVERIFY(!progressSpy.isEmpty());
        QCOMPARE(progressSpy.last().at(0).toInt(), 100);
    }

    void cancelStopsParsing()
    {
        QByteArray body;
        for(int i = 0; i < 2000; ++i)
            body += xmlLog();

            std::atomic<bool> cancelFlag = {false};
            parser->setCancelFlag(&cancelFlag);
            QObject::connect(parser.get(), &XmlLogParser::counts, parser.get(),
                             [&](qint64 parsed, qint64)
                             {
                                 if(parsed >= 500)
                                     cancelFlag = true;
                             });

        QCOMPARE(parseData(logs(body)).size(), 500);
    }
};

QTEST_MAIN(XmlParserTest);
#include "xmlLogParserTest.moc"