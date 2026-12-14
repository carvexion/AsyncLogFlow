#include <QtTest>
#include <memory>
#include <QBuffer>
#include <atomic>
#include <QSignalSpy>
#include <QFile>
#include "parser/regexlogparser.h"

class RegexParserTest : public QObject
{
    Q_OBJECT

private:
    std::unique_ptr<RegexLogParser> parser;

    QVector<LogEntry> parseData(const QByteArray& data)
    {
        QBuffer file;
        file.setData(data);
        file.open(QIODevice::ReadOnly | QIODevice::Text);
        return parser->parse(file);
    }

private slots:
    void init() {parser = std::make_unique<RegexLogParser>();}
    void cleanup() {parser.reset();}

    void fullLine()
    {
        const auto result = parseData("2026-12-09T10:00:00 app INFO started\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].timestamp, QDateTime::fromString("2026-12-09T10:00:00", Qt::ISODate));
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("started"));
    }

    void noSource()
    {
        const auto result = parseData("2026-12-09T10:00:00 INFO started");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].source, QString("undefined"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("started"));
    }

    void noLevelSkipped()
    {
        QVERIFY(parseData("2026-12-09T10:00:00 app just exit\n").isEmpty());
    }

    void messageWithLevelWords()
    {
        const auto result = parseData("2026-12-09T10:00:00 app INFO ERROR happend\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].source, QString("app"));
        QCOMPARE(result[0].level, QString("INFO"));
        QCOMPARE(result[0].message, QString("ERROR happend"));
    }

    void ambigousFirstWord()
    {
        const auto result = parseData("2026-12-09T10:00:00 INFO ERROR disk full\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].source, QString("INFO"));
        QCOMPARE(result[0].level, QString("ERROR"));
        QCOMPARE(result[0].message, QString("disk full"));
    }

    void spaceSeparatedData()
    {
        const auto result = parseData("2026-12-04 09:00:00 INFO started\n");
        QCOMPARE(result.size(), 1);
    }

    void dateShapeOkButInvalid()
    {
        QVERIFY(parseData("2026-13-45T99:99:99 INFO x\n").isEmpty());
    }

    void garbageAmongGood()
    {
        const auto result = parseData("2026-12-09T10:00:00 app INFO first\n"
                                      "blah blah blah\n"
                                      "2026-12-09T10:00:00 app INFO third\n");
        QCOMPARE(result.size(), 2);
        QCOMPARE(result[0].message, QString("first"));
        QCOMPARE(result[1].message, QString("third"));
    }

    void blanLines()
    {
        const auto result = parseData("2026-12-04T10:00:00 app INFO first\n"
                                      "\n"
                                      "  \n"
                                      "2026-12-09T10:00:00 app INFO second");
        QCOMPARE(result.size(), 2);
    }

    void crlf()
    {
        const auto result = parseData("2026-12-09T10:00:00 app INFO first\r\n"
                                      "2026-12-09T10:00:00 app INFO second\r\n");
        QCOMPARE(result.size(), 2);
        QCOMPARE(result[0].message, QString("first"));
    }

    void messageTrimmed()
    {
        const auto result = parseData("2026-12-09T10:00:00 INFO text with spaces \n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].message, QString("text with spaces"));
    }

    void tabsAsSepaators()
    {
        const auto result = parseData("2026-12-09T10:00:00\tapp\tINFO\tstarted\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].source, QString("app"));
    }

    void emptyFile()
    {
        QVERIFY(parseData("").isEmpty());
    }

    void parserOpenCloseDevice()
    {
        QBuffer file;
        file.setData("2026-12-09T10:00:00 app INFO started");
        QCOMPARE(parser->parse(file).size(), 1);
    }

    void missingFile()
    {
        QFile file("/no/such/file.log");
        QVERIFY(parser->parse(file).isEmpty());
    }

    void levels_data()
    {
        QTest::addColumn<QByteArray>("level");
        QTest::addColumn<QString>("expected");

        QTest::newRow("trace") << QByteArray("TRACE") << QString("TRACE");
        QTest::newRow("debug") << QByteArray("DEBUG") << QString("DEBUG");
        QTest::newRow("info") << QByteArray("INFO") << QString("INFO");
        QTest::newRow("warn") << QByteArray("WARN") << QString("WARNING");
        QTest::newRow("warning") << QByteArray("WARNING") << QString("WARNING");
        QTest::newRow("error") << QByteArray("ERROR") << QString("ERROR");
        QTest::newRow("fatal") << QByteArray("FATAL") << QString("FATAL");
        QTest::newRow("lower") << QByteArray("error") << QString("ERROR");
    }

    void levels()
    {
        QFETCH(QByteArray, level);
        QFETCH(QString, expected);

        const auto result = parseData("2026-12-09T10:00:00 " + level + " text\n");
        QCOMPARE(result.size(), 1);
        QCOMPARE(result[0].level, expected);
    }

    void countsLines()
    {
        QSignalSpy countSpy(parser.get(), &RegexLogParser::counts);
        QVERIFY(countSpy.isValid());

        parseData("2026-12-09T10:00:00 app INFO a\n"
                  "2026-12-09T10:00:01 app INFO b\n"
                  "2026-12-09T10:00:02 app INFO c\n");
        QCOMPARE(countSpy.count(), 2);
        QCOMPARE(countSpy.first().at(1).toLongLong(), qint64(3));
        QCOMPARE(countSpy.last().at(0).toLongLong(), qint64(3));
    }

    void countNoTrailingNewLine()
    {
        QSignalSpy countSpy(parser.get(), &RegexLogParser::counts);
        QVERIFY(countSpy.isValid());

        parseData("2026-12-09T10:00:00 app INFO a\n"
                  "2026-12-09T10:00:01 app INFO b\n"
                  "2026-12-09T10:00:02 app INFO c");
        QCOMPARE(countSpy.first().at(1).toLongLong(), qint64(3));
    }

    void countsWithGrade()
    {
        QSignalSpy countSpy(parser.get(), &RegexLogParser::counts);
        QVERIFY(countSpy.isValid());

        parseData("2026-12-09T10:00:00 app INFO a\n"
                  "garbage line\n"
                  "2026-12-09T10:00:02 app INFO c\n");
        QCOMPARE(countSpy.first().at(1).toLongLong(), qint64(3));
        QCOMPARE(countSpy.last().at(0).toLongLong(), qint64(2));
        QCOMPARE(countSpy.last().at(1).toLongLong(), qint64(2));
    }

    void progressEndAt100()
    {
        QSignalSpy progressSpy(parser.get(), &RegexLogParser::progress);
        QVERIFY(progressSpy.isValid());

        parseData("2026-12-09T10:00:00 app INFO a\n");

        QVERIFY(!progressSpy.isEmpty());
        QCOMPARE(progressSpy.last().at(0).toInt(), 100);
    }

    void cancelStopParsing()
    {
        QByteArray data;
        for(int i = 0; i < 2000; ++i)
            data += "2026-12-09T10:00:00 app INFO msg\n";

        std::atomic<bool> cancelFlag{false};
        parser->setCancelFlag(&cancelFlag);
        QObject::connect(parser.get(), &RegexLogParser::counts, parser.get(),
                         [&](qint64 parsed, qint64)
                         {
                            if(parsed >= 500)
                                cancelFlag = true;
                         });

        QCOMPARE(parseData(data).size(), 500);
    }
};

QTEST_MAIN(RegexParserTest)
#include "regexLogParserTest.moc"