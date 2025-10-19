import Alamofire
import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    private init() {}
    
    private let baseURL = "http://172.20.10.6:5000"
    
    func sendMessageOnboard(_ message: String,
                            sessionID: String,
                            completion: @escaping (ChatResponse?) -> Void) {
        let url = "\(baseURL)/chatOnboarding"
        let parameters: [String: Any] = [
            "user_message": message,
            "session_id": sessionID
        ]
        
        AF.request(url, method: .post,
                   parameters: parameters,
                   encoding: JSONEncoding.default)
            .validate()
            .responseDecodable(of: ChatResponse.self) { response in
                switch response.result {
                case .success(let data):
                    completion(data)
                case .failure(let error):
                    print("❌ Network error:", error.localizedDescription)
                    completion(nil)
                }
            }
    }
    
    func deleteRedisKey(_ sessionID: String) {
        let url = "\(baseURL)/deleteRedisKey"
        let parameters = ["session_id": sessionID]

        AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default)
            .response { response in
                print("🧹 Deleted Redis key:", sessionID)
            }
    }

}

struct ChatResponse: Codable {
    let bot_message: String
    let onboarding_completed: String
    let session_id: String
}
