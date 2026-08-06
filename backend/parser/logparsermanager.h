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

public:
    explicit LogParserManager(QObject *parent  = nullptr);

    QVector<LogEntry> parse(const QString &path, const QByteArray &data);

private:
    const QVector<ILogParser*> parsers;

    RegexLogParser regex;

    CsvLogParser csv;

    JsonLogParser json;

    XmlLogParser xml;

signals:
    void operationStatus(const QString &text);

    void progress(int value);
};
