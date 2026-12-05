#pragma once
#include <QString>
#include <QXmlStreamReader>
#include <QIODevice>
#include "ilogparser.h"

class XmlLogParser : public ILogParser
{
public:
    explicit XmlLogParser(QObject *parent = nullptr);
    QVector<LogEntry> parse(QIODevice& device) override;
    QString name() const override;
    QString extension() const override;

private:
    LogEntry parseElement(QXmlStreamReader &xml) const;
};
