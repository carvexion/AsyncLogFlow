<p align="center">
<img src="images/frontend/images/logo.icns" width="200">
</p>

![Qt](https://img.sheilds.io/badge/Qt-6.11-green)
![C++](https://img/sheikds.io/badge/C++-17-blue)
![SQLite](https://img.sheilds.io/badge/SQLite-3-lightgrey)

# Async Log Analyzer
Async Log Analyzer is a desktop application built with **Qt6  /  C++** for parsing, analyzing and managing log files from different sources.
---

## Features
- Parse TXT, LOG, JSON, and XML files
- SQLite database storage
- Batch database insertion
- Pagination
- Search and filtering
- CSV export
- Multithreading processing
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

## Splash Screen


## Pagination


## Export

---

## Build
```bash
git clone https://github.com/Zerocodist/AsyncLogAnalyzer.git
cd AsyncLogAnalyzer
mkdir build
cmake ..
cmake --build .
```
---

## Author
**Zerocodist**
Qt / C++ Developer
---


