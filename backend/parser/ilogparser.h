#pragma once

#include <QVector>
#include <QString>
#include <QObject>
#include <QIODevice>
#include <atomic>
#include "logentry.h"

class ILogParser : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY(ILogParser)

public:
    explicit ILogParser(QObject *parent = nullptr)
        : QObject(parent)
    {}

    virtual ~ILogParser() = default;
    virtual QVector<LogEntry> parse(QIODevice &device) = 0;
    virtual QString name() const = 0;
    virtual QString extension() const = 0;
    void setCancelFlag(const std::atomic<bool>* flag) {m_cancel = flag;}

protected:
    bool isCancelled() const {return m_cancel && m_cancel->load(); }
    static qint64 countLines(QIODevice &device)
    {
        if(device.isSequential()) return 0;

        device.seek(0);
        qint64 n = 0;
        char last = '\n';
        while(!device.atEnd())
        {
            const QByteArray chunk = device.read(1 << 20);
            n += chunk.count('\n');
            if(!chunk.isEmpty())
                last = chunk.back();
        }
        if(last != '\n') ++n;
        device.seek(0);
        return n;
    }

signals:
    void progress(int value);
    void counts(qint64 parsed, qint64 total);

private:
    const std::atomic<bool>* m_cancel = nullptr;
};