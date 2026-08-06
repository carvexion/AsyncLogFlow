#pragma once

#include <QString>
#include "ilogparser.h"
#include <QXmlStreamReader>

class XmlLogParser : public ILogParser
{
public:
    explicit XmlLogParser(QObject *parent = nullptr);

    QVector<LogEntry> parse(const QByteArray &data) override;

    QString name() const override;

    QString extension() const override;

private:
    LogEntry parseElement(QXmlStreamReader &xml) const;
};
