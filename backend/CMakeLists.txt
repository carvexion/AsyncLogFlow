file(GLOB_RECURSE MY_BACKEND_FILES
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}/"
    "*.h" "*.cpp"
)

qt_add_library(AsyncLogFlowCore STATIC
    ${MY_BACKEND_FILES}
)

target_include_directories(AsyncLogFlowCore PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}
)

target_link_libraries(AsyncLogFlowCore PUBLIC
    Qt6::Core
    Qt6::Sql
    Qt6::Widgets
    Qt6::Svg
)