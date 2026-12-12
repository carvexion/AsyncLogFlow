#include <QtTest>
#include <QSignalSpy>
#include <QBuffer>
#include <memory>
#include <QFile>
#include <atomic>
#include <parser/jsonlogparser.h>

class JsonParserTest : public QObject
{
    Q_OBJECT

private:
    std::unique_ptr<JsonLogParser> parser;

    QVector<LogEntry> parseData(const QByteArray& data)
    {
        QBuffer file;
        file.setData(data);
        file.open(QIODevice::ReadOnly | QIODevice::Text);
        return parser->parse(file);
    }

private slots:
    void init(){parser = std::make_unique<JsonLogParser>();}
    void cleanup(){parser.reset();}

    void arrayNormal()
    {
        const auto result = parseData(R"([{"timestamp":"2026-05-24T10:00:00","source":"app","level":"INFO","message":"started"}])");

        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].timestamp, QDateTime::fromString("2026-05-24T10:00:00", Qt::ISODate));
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("started"));
    }

    void linesNormal()
    {
        const auto result = parseData(R"(
        {"timestamp":"2026-12-09T10:00:00","source":"system","level":"INFO","message":"first"}
        {"timestamp":"2026-12-09T10:00:01","source":"messenger","level":"WARN","message":"second"})");
        QCOMPARE(result.size(), 2);
        QCOMPARE(result[0].message, QString("first"));
        QCOMPARE(result[1].message, QString("second"));
    }

    void missingRequiredField()
    {
        const auto result = parseData(R"([
        {"timestamp":"2026-12-09T10:00:00","source":"system","message":"ended"},
        {"timestamp":"2026-12-09T10:00:01","source":"messenger","level":"INFO","message":"hello"}
        ])");

        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("hello"));
    }

    void emptyFile()
    {
        QVERIFY(parseData("").isEmpty());
    }

    void emptyArray()
    {
        QVERIFY(parseData("[]").isEmpty());
    }

    void brokenJson()
    {

        const auto result = parseData(R"([{"timestamp":)");
        QVERIFY(result.isEmpty());
    }

    void emptyValuesOrBadDate()
    {

        const auto result = parseData(R"([
        {"timestamp":"good","source":"system","level":"INFO","message":"hi"},
        {"timestamp":"2026-12-09T10:00:00","source":"messenger","level":"","message":"look"},
        {"timestamp":"2026-05-24T10:00:00","source":"app","level":"INFO","message":"started"}
        ])");
        QCOMPARE(result.size(), 1);
    }

    void nonObjectItems()
    {
        const auto result = parseData(R"([1, "text", {"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"ok"}])");
        QCOMPARE(result.size(), 1);
    }

    void badLineAmongGood()
    {
        const auto result = parseData(R"(
        {"timestamp":"2026-12-09T10:00:00","source":"app","level":"INFO","message":"first"}
        {oops this is not json
        {"timestamp":"2026-12-09T10:00:02","source":"system","level":"INFO","message":"third"}
        )");
        QCOMPARE(result.size(), 2);
    }

    void leadingWhiteSpace()
    {
        const auto result = parseData("\n \n "
                                      R"([{"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"ok"}])");
        QCOMPARE(result.size(), 1);
    }

    void progressArrayMode()
    {
        QSignalSpy progressSpy(parser.get(), &JsonLogParser::progress);
        QVERIFY(progressSpy.isValid());

        parseData(R"([
        {"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"a"},
        {"timestamp":"2026-12-09T10:00:01","level":"INFO","message":"b"},
        {"timestamp":"2026-12-09T10:00:02","level":"INFO","message":"c"},
        {"timestamp":"2026-12-09T10:00:03","level":"INFO","message":"d"}
        ])");

        QCOMPARE(progressSpy.count(), 4);
        QCOMPARE(progressSpy.first().at(0).toInt(), 25);
        QCOMPARE(progressSpy.last().at(0).toInt(), 100);
    }

    void invalidFormat()
    {
        QVERIFY(parseData("hello").isEmpty());
    }

    void parserOpenClosedDevice()
    {
        QBuffer file;
        file.setData(R"([{"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"hi"}])");

        QCOMPARE(parser->parse(file).size(), 1);
    }

    void missingFileGivesNothing()
    {
        QFile file("/no/such/file.json");
        QVERIFY(parser->parse(file).isEmpty());
    }

    void progressLinesMode()
    {
        QSignalSpy progressSpy(parser.get(), &JsonLogParser::progress);

        parseData(R"({"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"a"}
                    {"timestamp":"2026-12-09T10:00:01","level":"INFO","message":"b"})");

        QVERIFY(!progressSpy.isEmpty());
        QCOMPARE(progressSpy.last().at(0).toInt(), 100);
    }

    void crlfLines()
    {
        const auto result = parseData("{\"timestamp\":\"2026-12-09T10:00:00\",\"level\":\"INFO\",\"message\":\"first\"}\r\n"
                                      "{\"timestamp\":\"2026-12-09T10:00:01\",\"level\":\"INFO\",\"message\":\"second\"}\r\n");
        QCOMPARE(result.size(), 2);
    }

    void countsArrayMode()
    {
        QSignalSpy countSpy(parser.get(), &JsonLogParser::counts);
        QVERIFY(countSpy.isValid());

        parseData(R"([
        {"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"a"},
        {"timestamp":"2026-12-09T10:00:01","level":"INFO","message":"b"},
        {"timestamp":"2026-12-09T10:00:02","level":"INFO","message":"c"},
        {"timestamp":"2026-12-09T10:00:03","level":"INFO","message":"d"}])");

        QCOMPARE(countSpy.count(), 2);
        QCOMPARE(countSpy.first().at(1).toLongLong(), qint64(4));
        QCOMPARE(countSpy.last().at(0).toLongLong(), qint64(4));
    }

    void countLinesMode()
    {
        QSignalSpy countSpy(parser.get(), &JsonLogParser::counts);
        QVERIFY(countSpy.isValid());

        parseData(R"({"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"a"}
                    {"timestamp":"2026-12-09T10:00:01","level":"INFO","message":"b"}
                    {"timestamp":"2026-12-09T10:00:02","level":"INFO","message":"c"})");
        QCOMPARE(countSpy.count(), 2);
        QCOMPARE(countSpy.first().at(1).toLongLong(), qint64(3));
        QCOMPARE(countSpy.last().at(0).toLongLong(), qint64(3));
    }

    void cancelStopsArrayMode()
    {
        QByteArray data = "[";
        for(int i = 0; i < 2000; ++i)
        {
            if(i) data += ",";
            data += R"({"timestamp":"2026-12-09T10:00:00","level":"INFO","message":"msg"})";
        }
        data += "]";

        std::atomic<bool> cancelFlag = {false};
        parser->setCancelFlag(&cancelFlag);
        QObject::connect(parser.get(), &JsonLogParser::counts, parser.get(),
                         [&](qint64 parsed, qint64)
                         {
                             if(parsed >= 500)
                                 cancelFlag = true;
                         });
        QCOMPARE(parseData(data).size(), 500);
    }
};


QTEST_MAIN(JsonParserTest)
#include "jsonParserTest.moc"