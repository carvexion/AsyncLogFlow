<p align="center">
<img src="resources/icons/AppLogo.png" width="200">
</p>

![Qt](https://img.shields.io/badge/Qt-6.8.3-brightgreen)
![C++](https://img.shields.io/badge/C++-17-blue)
![SQLite](https://img.shields.io/badge/SQLite-3-lightgrey)
![CMake](https://img.shields.io/badge/CMake-build-blue)
![QML](https://img.shields.io/badge/QML-purple)
![Platforms](https://img.shields.io/badge/platform-macOS%20%7C%20Windows%20%7C%20Linux-lightgrey)
[![Build](https://github.com/carvexion/AsyncLogFlow/actions/workflows/build.yml/badge.svg)](https://github.com/carvexion/AsyncLogFlow/actions)
[![Release](https://img.shields.io/github/v/release/carvexion/AsyncLogFlow)](https://github.com/carvexion/AsyncLogFlow/releases)

# Async Log Analyzer
Async Log Analyzer is a desktop application built with **Qt6  /  C++17** for parsing, analyzing and managing log files from different sources.

---

## Features
- Parse CSV, LOG (regex-based), JSON (array and one object per line) and XML files
- Automatic format detection
- SQLite storage with batch insertion; duplicate entries are skipped
- Pagination with configurable limit and offset
- Search by text and filter by level
- CSV export
- Multithreaded parsing with progress, counters and cancel
- Settings: UI sounds, notifications, default log path
- Pixel-art Qt Quick (QML) interface with custom cursors and animated shader background
  
---

## Technologies
- Qt 6.8.3
- C++17
- QML / Qt Quick
- GLSL (Qt Shader Tools)
- SQLite
- CMake
- Qt Test
  
---

## Architecture
```text
Frontend (QML)
      |
AppController
      |
    Worker
      |
LogProcessor
      |
  --- | ---------
 |               |
Database   ParserManager
                 |
            All parsers
```text

---

## Screenshots
### Splash Screen
<p>
<img src="assets/screenshots/SplashScreen.png" width="500">  <imgsrc="assets/screenshots/MainScreen.png" width="500">
</p>

---

## Demo

https://github.com/user-attachments/assets/c22c2def-6dfd-4a2e-9a39-61b85b4bdad6


---
      
## Build
```bash
git clone https://github.com/carvexion/AsyncLogFlow.git
cd AsyncLogFlow
mkdir build
cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH=/path/to/Qt/6.8.3/<platform>
cmake --build . --config Release
```

---

## Supported Log Format
CSV example:
```csv
timestamp,source,level,message
2026-08-05T10:15:30,api,INFO,Application started
2026-07-06T12:13:40,system,WARNING,File not found
2026-09-08T06:14:50,db,ERROR,Database connection failed
```

LOG example
```text
2026-08-05T10:15:30 INFO Application started
2026-07-06T12:13:40 WARN File not found
2026-09-08T06:14:50 ERROR Database connection failed
```

One JSON object per line:
```json

{"timestamp": "2026-08-05T10:15:30", "level": "INFO", "message": "Application started"}{"timestamp": "2026-08-05T10:16:00", "level": "ERROR", "message": "Connection lost"}

```

JSON multiple entries:
```json
[
{"timestamp": "2026-08-05T10:15:30", "level": "INFO", "message": "Application started"}
{"timestamp": "2026-08-05T10:16:00", "level": "ERROR", "message": "Connection lost"}
]
```

XML example:

```xml
<logs>
      <log>
            <timestamp>2026-08-05T10:12:20</timestamp>
            <level>INFO</level>
            <message>Application started</message>
      </log>
      <log>
            <timestamp>2026-08-05T10:15:30</timestamp>
            <level>WARNING</level>
            <message>File not found</message>
      </log>
</logs>
```

## Test data
The `test_logs/` folder contains sample files for every parser (small and large):
- `test_small.csv`, `test_large.csv` - CSV parser
- `test_small.log`, `test_large.log` - LOG parser
- `test_small_array.json`, `test_small_lines.json` and large versions - JSON parser
- `test_small.xml`, `test_large.xml` - XML parser
  
---

## Project tests
This directory contains project tests.

Currently, testing functionality is under development and will be expanded in future updates.

Planned:
- Unit test for log parsers
- Database tests
- Model and controller tests
- Integration testing

More tests will be added soon.

---

## Author
Carvexion++
Qt / C++ Developer

