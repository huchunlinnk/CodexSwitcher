import Foundation
import Combine

class ConfigStore: ObservableObject {
    @Published var configs: [CodexConfig] = []
    @Published var activeConfigId: UUID?
    
    private let saveURL: URL
    
    init() {
        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
        let dir = appSupport.appendingPathComponent("CodexSwitcher", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true, attributes: nil)
        self.saveURL = dir.appendingPathComponent("configs.json")
        
        load()
    }
    
    func load() {
        if let data = try? Data(contentsOf: saveURL),
           let saved = try? JSONDecoder().decode(SavedData.self, from: data) {
            self.configs = saved.configs
            self.activeConfigId = saved.activeConfigId
        } else {
            self.configs = defaultConfigs()
            self.activeConfigId = nil
            save()
        }
    }
    
    func save() {
        let saved = SavedData(configs: configs, activeConfigId: activeConfigId)
        if let data = try? JSONEncoder().encode(saved) {
            try? data.write(to: saveURL)
        }
    }
    
    func add(config: CodexConfig) {
        configs.append(config)
        save()
    }
    
    func update(config: CodexConfig) {
        if let index = configs.firstIndex(where: { $0.id == config.id }) {
            configs[index] = config
            save()
        }
    }
    
    func delete(config: CodexConfig) {
        configs.removeAll { $0.id == config.id }
        if activeConfigId == config.id {
            activeConfigId = nil
        }
        save()
    }
    
    func activate(config: CodexConfig) {
        activeConfigId = config.id
        save()
    }
    
    private func defaultConfigs() -> [CodexConfig] {
        [
            CodexConfig(name: "aigateway.chat", baseURL: "https://aigateway.chat", apiKey: ""),
            CodexConfig(name: "openrouter.icu", baseURL: "https://openrouter.icu", apiKey: ""),
            CodexConfig(name: "quan2go", baseURL: "https://capi.quan2go.com/openai", apiKey: ""),
            CodexConfig(name: "jnm.lol", baseURL: "https://www.jnm.lol/v1", apiKey: ""),
            CodexConfig(name: "leishen-ai.cn", baseURL: "https://leishen.leishen-ai.cn/v1", apiKey: ""),
            CodexConfig(name: "yh.m7ai.com", baseURL: "https://yh.m7ai.com/v1", apiKey: "")
        ]
    }
}

struct SavedData: Codable {
    var configs: [CodexConfig]
    var activeConfigId: UUID?
}
