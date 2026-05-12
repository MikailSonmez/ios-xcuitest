import Foundation

class Logger {

    static func log(_ message: String) {
        print("🧪 [TEST LOG]: \(message)")
    }

    static func error(_ message: String) {
        print("❌ [ERROR]: \(message)")
    }
}