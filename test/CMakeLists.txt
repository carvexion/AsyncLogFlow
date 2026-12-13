find_package(Qt6 REQUIRED COMPONENTS Test)

set(TEST_NAMES
    jsonParserTest
    csvLogParserTest
    xmlLogParserTest
    #regexLogParserTest
    #databaseTest
)

foreach(TEST_NAME ${TEST_NAMES})
    qt_add_executable(${TEST_NAME} ${TEST_NAME}.cpp)
    target_link_libraries(${TEST_NAME} PRIVATE
        AsyncLogFlowCore
        Qt6::Test
    )
    add_test(NAME ${TEST_NAME} COMMAND ${TEST_NAME})
endforeach()

