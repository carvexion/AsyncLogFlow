#pragma once

#include <QString>
#include "ilogparser.h"

class RegexLogParser : public   ILogParser
{
public:
    explicit RegexLogParser(QObject *parent = nullptr);

    QVector<LogEntry> parse(const QByteArray &data) override;

    QString name() const override;

    QString extension() const override;

private:
    LogEntry parseLine(const QString &line) const;
};

