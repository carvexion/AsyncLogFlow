#pragma once
#include <QIODevice>
#include "ilogparser.h"

class CsvLogParser : public ILogParser
{
    Q_DISABLE_COPY(CsvLogParser)

public:
    explicit CsvLogParser(QObject *parent = nullptr);
    QVector<LogEntry> parse(QIODevice& device) override;
    QString name() const override;
    QString extension() const override;

private:
    struct ColumnIndices
    {
        int timestamp = -1;
        int level = -1;
        int source = -1;
        int message = -1;
        int totalHeaders = 0;
    };
    LogEntry parseLine(const QString &line,const ColumnIndices& cols) const;
    bool isValidHeader(const QStringList &headers) const;
    QStringList splitCsvLine(const QString &line, bool *ok = nullptr) const;
};
