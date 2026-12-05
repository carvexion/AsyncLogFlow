#pragma once
#include "ilogparser.h"
#include "logentry.h"
#include "regexlogparser.h"
#include "csvlogparser.h"
#include "jsonlogparser.h"
#include "xmllogparser.h"
#include <QObject>

class LogParserManager : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY(LogParserManager)

public:
    explicit LogParserManager(QObject *parent  = nullptr);
    QVector<LogEntry> parse(const QString &path,QIODevice &device,const QString& format);
    void setCancelFlag(const std::atomic<bool>* flag);

private:
    const QVector<ILogParser*> parsers;
    RegexLogParser regex;
    CsvLogParser csv;
    JsonLogParser json;
    XmlLogParser xml;

signals:
    void operationStatus(const QString &text);
    void progress(int value);
    void counts(qint64 parsed, qint64 total);
};
