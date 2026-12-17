import Logging
import Testing

@Test func loggerCreatesAndLogs() {
    let logger = Logger(label: "smoke")
    logger.info("hello")
    #expect(logger.label == "smoke")
}
