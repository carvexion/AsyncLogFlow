#pragma once
#include <QString>
#include <QXmlStreamReader>
#include <QIODevice>
#include "ilogparser.h"

class XmlLogParser : public ILogParser
{
    Q_DISABLE_COPY(XmlLogParser)

public:
    explicit XmlLogParser(QObject *parent = nullptr);
    QVector<LogEntry> parse(QIODevice& device) override;
    QString name() const override;
    QString extension() const override;
    qint64 countLogs(QIODevice &device) const;

private:
    LogEntry parseElement(QXmlStreamReader &xml) const;
};
