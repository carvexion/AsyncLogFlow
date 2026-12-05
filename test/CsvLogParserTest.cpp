#include "CsvLogParserTest.h"
#include "parser/csvlogparser.h"

#include <QFile>
#include <QDir>
#include <QtTest>

void CsvLogParserTest::parsesUnquotedCommasInMessage()
{
    CsvLogParser parser;

    const QByteArray data =
        "timestamp,level,message\n"
        "2026-01-12T08:21:49,WARNING,License expired, running in limited mode\n";

    const QVector<LogEntry> logs = parser.parse();

    QCOMPARE(logs.size(), 1);
    QCOMPARE(logs.first().level, QStringLiteral("WARNING"));
    QCOMPARE(logs.first().message,
             QStringLiteral("License expired, running in limited mode"));
    QVERIFY(logs.first().timestamp.isValid());
}

void CsvLogParserTest::keepsQuotedCommasInMessage()
{
    CsvLogParser parser;

    const QByteArray data =
        "timestamp,level,message\n"
        "2026-01-12T08:21:49,WARNING,\"License expired, running in limited mode\"\n";

    const QVector<LogEntry> logs = parser.parse(data);

    QCOMPARE(logs.size(), 1);
    QCOMPARE(logs.first().message,
             QStringLiteral("License expired, running in limited mode"));
}

void CsvLogParserTest::parsesProjectTestLogFile()
{
    const QStringList candidates = {
        QStringLiteral("../test_logs/test_logs.csv"),
        QStringLiteral("../../test_logs/test_logs.csv"),
        QDir::current().absoluteFilePath(QStringLiteral("test_logs/test_logs.csv"))
    };

    QString path;
    for(const QString &candidate : candidates)
    {
        if(QFile::exists(candidate))
        {
            path = candidate;
            break;
        }
    }

    QVERIFY2(!path.isEmpty(), "test_logs/test_logs.csv not found");

    QFile file(path);
    QVERIFY(file.open(QIODevice::ReadOnly));

    CsvLogParser parser;
    const QVector<LogEntry> logs = parser.parse(file.readAll());

    QVERIFY(logs.size() > 1);

    bool found = false;
    for(const LogEntry &entry : logs)
    {
        if(entry.message == QStringLiteral("License expired, running in limited mode"))
        {
            found = true;
            QCOMPARE(entry.level, QStringLiteral("WARNING"));
            break;
        }
    }

    QVERIFY2(found, "Expected unquoted comma message from test_logs.csv");
}
