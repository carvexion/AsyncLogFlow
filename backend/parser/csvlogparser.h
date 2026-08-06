#pragma once

#include "ilogparser.h"

class CsvLogParser : public ILogParser
{
public:
    explicit CsvLogParser(QObject *parent = nullptr);

    QVector<LogEntry> parse(const QByteArray &data) override;

    QString name() const override;

    QString extension() const override;

private:
    LogEntry parseLine(const QString &line) const;

    bool isValidHeader(const QStringList &headers) const;

    QStringList splitCsvLine(const QString &line) const;

};
