#pragma once
#include <QIODevice>
#include "ilogparser.h"

class JsonLogParser : public ILogParser
{
    Q_DISABLE_COPY(JsonLogParser)

public:
    explicit JsonLogParser(QObject *parent = nullptr);
    QVector<LogEntry> parse(QIODevice& device) override;
    QString name() const override;
    QString extension() const override;

private:
    LogEntry parseLine(const QJsonObject &object) const;
    bool isValidObject(const QJsonObject &object) const;
};
