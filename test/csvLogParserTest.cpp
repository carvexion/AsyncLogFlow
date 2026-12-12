#include <QtTest>
#include <QBuffer>
#include <QSignalSpy>
#include <atomic>
#include <memory>
#include <parser/csvlogparser.h>


class CsvParserTest : public QObject
{
    Q_OBJECT

private:
    std::unique_ptr<CsvLogParser> parser;
    QVector<LogEntry> parseData(const QByteArray& data)
    {
        QBuffer file;
        file.setData(data);
        file.open(QIODevice::ReadOnly | QIODevice::Text);
        return parser->parse(file);
    }

private slots:
    void init() {parser = std::make_unique<CsvLogParser>();}
    void cleanup() {parser.reset();}

    void normalLogCheck()
    {

        const auto result = parseData("timestamp,source,level,message\n"
                                      "2026-12-09T10:00:00,app,INFO,started");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].timestamp, QDateTime::fromString("2026-12-09T10:00:00", Qt::ISODate));
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("started"));
    }

    void emptyLogCheck()
    {
        QVERIFY(parseData("").isEmpty());
    }

    void invalidLogCheck()
    {
        const auto result = parseData("timestamp,source,level\n"
                                      "2026-12-09T10:00:00,app,INFO,started");
        QVERIFY(result.isEmpty());
    }

    void unusualLogCheck()
    {
        const auto result = parseData("timestamp,source,level,message\n"
                                      "2026-12-09T10:00:00,app,INFO,\"Hello, world\"\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("Hello, world"));
    }

    void signalsTest()
    {
        QSignalSpy countSpy(parser.get(), &CsvLogParser::counts);
        QSignalSpy progressSpy(parser.get(), &CsvLogParser::progress);
        QVERIFY(countSpy.isValid());
        QVERIFY(progressSpy.isValid());

        const auto result = parseData("timestamp,source,level,message\n"
                                      "2026-12-09T10:00:00,app,INFO,started");

        QCOMPARE(countSpy.count(), 2);

        QCOMPARE(countSpy.at(0).at(0).toLongLong(), qint64(0));
        QCOMPARE(countSpy.at(0).at(1).toLongLong(), qint64(1));
        QCOMPARE(countSpy.at(1).at(0).toLongLong(), qint64(1));
        QCOMPARE(countSpy.at(1).at(1).toLongLong(), qint64(1));

        QCOMPARE(progressSpy.count(), 1);
        QCOMPARE(progressSpy.at(0).at(0).toInt(), 100);
    }

    void badLogCheck()
    {
        const auto result = parseData("timestamp,source,level,message\n"
                                      "2026-12-09T10:00:00,app,INFO,first\n"
                                      "2026-12-09T10:00:01,app,INFO,\"oops\n"
                                      "2026-12-09T10:00:02,app,INFO,third\n");
        QCOMPARE(result.size(), 2);
        QCOMPARE(result[0].message, QString("first"));
        QCOMPARE(result[1].message, QString("third"));
    }

    void cancelStopParsing()
    {
        QByteArray data = "timestamp,source,level,message\n";
        for(int i = 0; i < 2000; ++i)
            data += "2026-12-05T10:00:00,app,INFO,msg\n";

        std::atomic<bool> cancelFlag{false};
        parser->setCancelFlag(&cancelFlag);

        QObject::connect(parser.get(), &CsvLogParser::counts, parser.get(),
                         [&](qint64 parsed, qint64)
                         {
                             if(parsed >= 500)
                                 cancelFlag = true;
                         });

        const auto result = parseData(data);
        QCOMPARE(result.size(), 500);
    }

    void wrongTitleCheck()
    {
        QVERIFY(parseData("level,source,message").isEmpty());
    }

    void invalidTitleCheck()
    {
        const auto result = parseData("Source, level,tImestamp, message\n"
                                      "app,INFO,2026-12-05T10:00:00,msg\n");

        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].timestamp, QDateTime::fromString("2026-12-05T10:00:00",Qt::ISODate));
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("msg"));
    }

    void crlflineEndings()
    {
        const auto result = parseData("timestamp,source,level,message\r\n"
                                      "2026-12-09T10:00:00,app,INFO,first\r\n"
                                      "2026-12-09T10:00:01,app,WARN,second\r\n");
        QCOMPARE(result.size(), 2);
        QCOMPARE(result[1].message, QString("second"));
        QCOMPARE(result[1].level, QString("WARN"));
    }

    void spaceBetweenLogs()
    {
        const auto result = parseData("timestamp,source,level,message\n"
                                      "2026-12-09T10:00:00,app,INFO,first\n"
                                      "\n"
                                      "  \n"
                                      "2026-12-09T10:00:01,app,WARN,second\n");
        QCOMPARE(result.size(), 2);
    }


    void missingFieldsGetUndefined()
    {

        const auto result = parseData("timestamp,source,level,message\n"
                                      "2026-12-09T10:00:00,app\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("undefined"));
        QCOMPARE(result[0].message, QString("undefined"));
    }
};


QTEST_MAIN(CsvParserTest)
#include "csvLogParserTest.moc"