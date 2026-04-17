import Foundation

struct CodexConfig: Codable, Identifiable, Equatable, Hashable {
    var id = UUID()
    var name: String
    var baseURL: String
    var apiKey: String
}
