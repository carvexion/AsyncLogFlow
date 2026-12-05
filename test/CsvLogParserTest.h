#ifndef CSVLOGPARSERTEST_H
#define CSVLOGPARSERTEST_H

#include <QObject>

class CsvLogParserTest : public QObject
{
    Q_OBJECT

private slots:
    void parsesUnquotedCommasInMessage();
    void keepsQuotedCommasInMessage();
    void parsesProjectTestLogFile();
};

#endif
