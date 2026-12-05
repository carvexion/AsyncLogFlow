find_package(Qt6 REQUIRED COMPONENTS Test)

file(GLOB_RECURSE TESTS_FILES
    CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}/"
    "*.h" "*.cpp"
)

qt_add_executable(AsyncLogFlowTest ${TESTS_FILES})

target_link_libraries(AsyncLogFlowTest PRIVATE
    AsyncLogFlowCore
    Qt6::Test
)

add_test(NAME AsyncLogFlowTest COMMAND AsyncLogFlowTest)