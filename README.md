<p align="center">
<img src="frontend/image/logo copy.png" width="200">
</p>

![Qt](https://img.shields.io/badge/Qt-6.11-brightgreen)
![C++](https://img.shields.io/badge/C++-17-blue)
![SQLite](https://img.shields.io/badge/SQLite-3-lightgrey)

# Async Log Analyzer
Async Log Analyzer is a desktop application built with **Qt6  /  C++17** for parsing, analyzing and managing log files from different sources.
---

## Features
- Parse TXT, LOG, JSON, and XML files
- SQLite database storage
- Batch database insertion
- Pagination
- Search and filtering
- CSV export
- Multithreaded processing
- Modern Qt Quick (QML) interface
- Animated shader background
---

## Technologies
- C++17
- Qt 6
- Qt Quick / QML
- SQLite
- CMake
- Qt Test
---

## Architecture
```
Frontend (QML)
      |
AppController
      |
    Worker
      |
LogProcessor
      |
Database + Parsers
```
---

## Screenshots
### Splash Screen
<p>
<img src="assets/screenshots/splashScreen.png" width="500">   
</p>
---

## Gif
<p>
<img src="assets/gif/demo.gif" width="600">
</p>
---
      
## Build
```bash
git clone https://github.com/Zerocodist/AsyncLogAnalyzer.git
cd AsyncLogAnalyzer
mkdir build
cd build
cmake ..
cmake --build .
```
---

## Supported Log Format
TXT / LOG example
```text
timestamp,level,message
2026-08-05T10:15:30,INFO,Application started
2026-07-06T12:13:40,WARNING,File not found
2026-09-08T06:14:50,ERROR, Database connection failed
```
JSON example:

```json
{
"timestamp": "2026-08-05T10:15:30",
"level": "INFO",
"message": "Application started"
}
```
XML example:

```xml
<log>
      <timestamp>2026-08-05T10:12:20</timestamp>
      <level>INFO</level>
      <message>Application started</message>
</log>
```

## Author
Zerocodist
Qt / C++ Developer

