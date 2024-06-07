import Foundation

class AuthManager {
    static let shared = AuthManager()
    
    private init() { }
    
    func authorize() async -> Bool {
        guard UserDefaults.accessToken == nil else { return false }
        
        do {
            let request = URLRequest(url: URL.login, timeoutInterval: 25)
            let result: Token? = try await URLSession.shared.post(request: request, auth: .basic(username: "admin", password: "ceVd0kcN55"))
            
            if let result {
                UserDefaults.accessToken = result.token
            }
        } catch {
            print("ERROR WHILE AUTHORIZATION: \(error)")
        }
        
        return true
    }
}

struct Token: Codable {
    let token: String
}
