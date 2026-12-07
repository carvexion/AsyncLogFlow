<p align="center">
<img src="frontend/resources/icons AppLogo.png" width="200">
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
- Parse CSV, LOG (regex- based), JSON, and XML files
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
- Qt 6.8.3
- C++17
- QML / Qt Quick
- GLSL (Qt Shader Tools)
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
  --- | ---------
 |              |
Database  ParserManager
                |
           All parsers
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
git clone https://github.com/carvexion/AsyncLogFlow.git
cd AsyncLogFlow
mkdir build
cd build
cmake ..
cmake --build .
```

---

## Supported Log Format
CSV example:
```csv
timestamp,level,message
2026-08-05T10:15:30,INFO,Application started
2026-07-06T12:13:40,WARNING,File not found
2026-09-08T06:14:50,ERROR,Database connection failed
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

JSON example(multiple entries):
```json
[
  {
    "timestamp": "2026-08-05T10:15:30",
    "level": "INFO",
    "message": "Application started"
  },
  {
    "timestamp": "2026-07-06T12:13:40",
    "level": "WARNING",
    "message": "File not found"
  }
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
- `test_logs/test_logs.csv` - CSV parser
- `test_logs/test_logs.log` - LOG parser
- `test_logs/test_logs_array.json` - JSON parser
- `test_logs/test_logs.xml` - XML parser
- 
---

## Project tests
This directory contains project rests.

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

