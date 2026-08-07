cmake_minimum_required(VERSION 3.16)

project(AsyncLogAnalyzer VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS
    Quick
    QuickControls2
    Core
    Sql
    Test
    Widgets
    ShaderTools
)

qt_standard_project_setup(REQUIRES 6.11)

qt_add_library(AsyncLogAnalyzerCore STATIC
   backend/database/database.h
   backend/database/database.cpp
   backend/parser/regexlogparser.h
   backend/parser/regexlogparser.cpp
   backend/parser/logentry.h
   backend/proxyModel/proxyModel.h
   backend/proxyModel/proxyModel.cpp
   backend/processor/logprocessor.h
   backend/processor/logprocessor.cpp
   backend/worker/logworker.h
   backend/worker/logworker.cpp
   backend/controller/controller.h
   backend/controller/controller.cpp
   backend/model/listModel.h
   backend/model/listModel.cpp
   backend/parser/ilogparser.h
   backend/parser/jsonlogparser.h backend/parser/jsonlogparser.cpp
   backend/parser/csvlogparser.h backend/parser/csvlogparser.cpp
   backend/parser/xmllogparser.h backend/parser/xmllogparser.cpp
   backend/parser/logparsermanager.h backend/parser/logparsermanager.cpp
   backend/parser/processResult.h
)

target_link_libraries(AsyncLogAnalyzerCore
    PUBLIC
        Qt6::Core
        Qt6::Sql
        Qt6::Widgets
)

target_include_directories(AsyncLogAnalyzerCore
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/backend
)

qt_add_executable(AsyncLogAnalyzerApp
    frontend/main.cpp
)

qt6_add_shaders(AsyncLogAnalyzerApp "my_liqui_shader"
    PREFIX
        "/local_shaders"
    BASE
        "frontend/shaders"
    FILES
        "frontend/shaders/LiquiGradient.frag"
)

set_source_files_properties(
    frontend/components/LogStyle.qml
    PROPERTIES
        QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(AsyncLogAnalyzerApp
    URI AsyncLogAnalyzer
    QML_FILES
        frontend/Main.qml
        frontend/screens/MainScreen.qml
        frontend/screens/SplashScreen.qml
        frontend/components/ActionButton.qml
        frontend/components/FileSelector.qml
        frontend/components/LogList.qml
        frontend/components/LogDelegate.qml
        frontend/components/CustomProgressBar.qml
        frontend/components/Notification.qml
        frontend/components/PaginationPanel.qml
        frontend/dialog/CustomFileDialog.qml
        frontend/components/LogStyle.qml
        frontend/components/AnimatedBackground.qml
        frontend/components/ExitPopup.qml
        frontend/components/InfoPopup.qml
        frontend/components/ExtraButton.qml
        frontend/components/CustomCheckBox.qml
        frontend/components/ConfirmDialog.qml
        frontend/components/SearchField.qml
        frontend/components/CustomRectangle.qml
        frontend/components/CustomDrawer.qml
        frontend/components/PageScroll.qml
)

target_link_libraries(AsyncLogAnalyzerApp
    PRIVATE
        AsyncLogAnalyzerCore
        Qt6::Quick
        Qt6::QuickControls2
)

qt_add_executable(AsyncLogAnalyzerTest
    test/main.cpp
)

target_link_libraries(AsyncLogAnalyzerTest
    PRIVATE
        AsyncLogAnalyzerCore
        Qt6::Test
)

target_sources(AsyncLogAnalyzerApp PRIVATE
    frontend/image/logo.icns
)

set_source_files_properties(
    frontend/image/logo.icns
    PROPERTIES
    MACOSX_PACKAGE_LOCATION "Resources"
)

set_target_properties(AsyncLogAnalyzerApp PROPERTIES

    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE_ICON_FILE logo.icns
)


install(TARGETS AsyncLogAnalyzerApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)


