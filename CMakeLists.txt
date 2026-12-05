cmake_minimum_required(VERSION 4.4.5)

project(AsyncLogFlow VERSION 0.1 LANGUAGES CXX)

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
    Svg
)

qt_standard_project_setup(REQUIRES 6.11)

add_subdirectory(backend)

qt_add_executable(AsyncLogFlowApp
    frontend/main.cpp
)

qt6_add_shaders(AsyncLogFlowApp "my_liqui_shader"
    PREFIX
        "/all_shaders"
    BASE
        "frontend/shaders"
    FILES
        "frontend/shaders/LiquiGradient.frag"
        "frontend/shaders/Wave.frag"
        "frontend/shaders/MenuColumn.frag"
        "frontend/shaders/blur/HorizontalBlur.frag"
        "frontend/shaders/blur/VerticalBlur.frag"
        "frontend/shaders/PixelLines.frag"
)

set_source_files_properties(
    frontend/components/LogStyle.qml
    frontend/components/fontComponents/MPlusFonts.qml
    frontend/components/fontComponents/PressStart2P.qml
    frontend/components/fontComponents/PixelifySans.qml
    frontend/components/fontComponents/ThaleahFat.qml
    frontend/components/fontComponents/EarlyGameBoy.qml
    frontend/components/fontComponents/JetBrainsMono.qml

    PROPERTIES
        QT_QML_SINGLETON_TYPE TRUE
)

file(GLOB_RECURSE MY_QML_FILES
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "frontend/*.qml"
)

file(GLOB_RECURSE MY_QML_SOUNDS
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "resources/sounds/*.wav"
)

file(GLOB_RECURSE MY_QML_RESOURCES
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "resources/fonts/*.ttf"
)

file(GLOB_RECURSE MY_QML_ICONS
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "resources/icons/*.icns" "resources/icons/listIcons/*.png"
    "resources/icons/*.png" "resources/icons/*.svg"
)

file(GLOB_RECURSE MY_QML_CURSORS
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "resources/cursors/*.svg"
)

qt_add_qml_module(AsyncLogFlowApp
    URI AsyncLogFlow
    VERSION 1.0

    SOURCES
        frontend/cursorSetting/cursorSetting.h frontend/cursorSetting/cursorSetting.cpp

    QML_FILES
        ${MY_QML_FILES}
        
    RESOURCES
        ${MY_QML_RESOURCES}
        ${MY_QML_SOUNDS}
        ${MY_QML_ICONS}
        ${MY_QML_CURSORS}
        QML_FILES frontend/components/mainScreenComponents/topComponents/components/TopBorders.qml
        QML_FILES frontend/components/mainScreenComponents/topComponents/TopComponents.qml
        QML_FILES frontend/components/mainScreenComponents/topComponents/components/TopRow.qml
        QML_FILES frontend/components/mainScreenComponents/middleComponents/components/ButtonFigure.qml
        QML_FILES
        QML_FILES frontend/components/mainScreenComponents/bottomComponents/components/ElapsedAndCancel.qml
        QML_FILES frontend/components/mainScreenComponents/middleComponents/ParametersMenu.qml
        QML_FILES frontend/components/mainScreenComponents/middleComponents/components/CustomSlider.qml
)

target_link_libraries(AsyncLogFlowApp
    PRIVATE
        AsyncLogFlowCore
        Qt6::Quick
        Qt6::QuickControls2
)

target_sources(AsyncLogFlowApp PRIVATE
    resources/icons/AppLogo.icns
)

set_source_files_properties(
    resources/icons/AppLogo.icns
    PROPERTIES
    MACOSX_PACKAGE_LOCATION "Resources"
)

target_include_directories(AsyncLogFlowApp
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/frontend/cursorSetting
)

#enable_testing()
#add_subdirectory(test)


set_target_properties(AsyncLogFlowApp PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE_ICON_FILE AppLogo.icns
)

install(TARGETS AsyncLogFlowApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)


