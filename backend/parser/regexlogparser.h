#pragma once
#include <QString>
#include <QIODevice>
#include "ilogparser.h"

class RegexLogParser : public   ILogParser
{
    Q_DISABLE_COPY(RegexLogParser)

public:
    explicit RegexLogParser(QObject *parent = nullptr);
    QVector<LogEntry> parse(QIODevice &device) override;
    QString name() const override;
    QString extension() const override;

private:
    LogEntry parseLine(QStringView line) const;
};

