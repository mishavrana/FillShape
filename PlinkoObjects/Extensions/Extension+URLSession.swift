import Foundation
import UIKit

extension URLSession {
    func post<T: Codable>(
        request: URLRequest,
        auth: AuthType = .bearer,
        body: Data? = nil
    ) async throws -> T? {
        
        var request = request
        request.httpMethod = "POST"
        request.httpBody = body
        
        switch auth {
        case .basic(username: let username, password: let password):
            let logingString = "\(username):\(password)"
            let loginData = logingString.data(using: .utf8)
            let base64LogingString = loginData?.base64EncodedString()
            
            if let base64LogingString {
                request.addValue("Basic \(base64LogingString)", forHTTPHeaderField: "Authorization")
            }
        case .bearer:
            if let token = UserDefaults.accessToken {
                request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            }
        }
        
        let response = try await URLSession.shared.data(for: request)
        
        if 
            let httpResponse = response.1 as? HTTPURLResponse,
            200 ... 299 ~= httpResponse.statusCode
        {
            let result: T = try JSONDecoder().decode(T.self, from: response.0)
            return result
        }
        
        throw HTTPError.wrongResponse("POST", response.1.url?.absoluteString ?? "", (response.1 as? HTTPURLResponse)?.statusCode ?? 0, String(data: response.0, encoding: .utf8))
    }
    
    func postMultiPart<T: Codable>(
        multipart parameters: [MultiPartRequest],
        request: URLRequest
    ) async throws -> T {
        
        let boundary = "Boundary-\(UUID().uuidString)"
        let separator = "\r\n"
        var bodyData = Data()
        
        for parameter in parameters {
            let parameterName = parameter.key
            let mimeType = parameter.mimeType
            let type = parameter.type
            let data = parameter.data
            let parameterSrc = parameter.fileName ?? UUID().uuidString
            
            bodyData.append("--\(boundary + separator)")
            bodyData.append("Content-Disposition:form-data; name=\"\(parameterName)\"")
            
            if type.rawValue == "text" {
                bodyData.append("\(separator + separator)\(parameter.value)\(separator)")
            } else {
                bodyData.append("; filename=\"\(parameterSrc)\"\(separator)")
                if let mimeType {
                    bodyData.append("Content-Type: \"\(mimeType)\"\(separator + separator)")
                }
                if let data {
                    bodyData.append(data)
                }
                bodyData.append("\(separator)")
            }
        }
        
        bodyData.append("--\(boundary)--\(separator)");
        
        
        var request = request
        
        if let token = UserDefaults.accessToken {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        request.addValue("\(await UIDevice.current.identifierForVendor!.uuidString)", forHTTPHeaderField: "User-Agent")
        
        request.addValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        request.httpBody = bodyData
        
        
        let response = try await URLSession.shared.data(for: request)
        
        if
            let httpResponse = response.1 as? HTTPURLResponse,
            200 ... 299 ~= httpResponse.statusCode
        {
            let result: T = try JSONDecoder().decode(T.self, from: response.0)
            return result
        }
        
        throw HTTPError.wrongResponse("POST", response.1.url?.absoluteString ?? "", (response.1 as? HTTPURLResponse)?.statusCode ?? 0, String(data: response.0, encoding: .utf8))
        
    }
    
    func patchMultiPart<T: Codable>(
        multipart parameters: [MultiPartRequest],
        request: URLRequest
    ) async throws -> T {
        
        let boundary = "Boundary-\(UUID().uuidString)"
        let separator = "\r\n"
        var bodyData = Data()
        
        for parameter in parameters {
            let parameterName = parameter.key
            let mimeType = parameter.mimeType
            let type = parameter.type
            let data = parameter.data
            let parameterSrc = parameter.fileName ?? UUID().uuidString
            
            bodyData.append("--\(boundary + separator)")
            bodyData.append("Content-Disposition:form-data; name=\"\(parameterName)\"")
            
            if type.rawValue == "text" {
                bodyData.append("\(separator + separator)\(parameter.value)\(separator)")
            } else {
                bodyData.append("; filename=\"\(parameterSrc)\"\(separator)")
                if let mimeType {
                    bodyData.append("Content-Type: \"\(mimeType)\"\(separator + separator)")
                }
                if let data {
                    bodyData.append(data)
                }
                bodyData.append("\(separator)")
            }
        }
        
        bodyData.append("--\(boundary)--\(separator)");
        
        
        var request = request
        
        if let token = UserDefaults.accessToken {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        request.addValue("\(await UIDevice.current.identifierForVendor!.uuidString)", forHTTPHeaderField: "User-Agent")
        
        request.addValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "PATCH"
        request.httpBody = bodyData
        
        
        let response = try await URLSession.shared.data(for: request)
        
        if
            let httpResponse = response.1 as? HTTPURLResponse,
            200 ... 299 ~= httpResponse.statusCode
        {
            let result: T = try JSONDecoder().decode(T.self, from: response.0)
            return result
        }
        
        throw HTTPError.wrongResponse("POST", response.1.url?.absoluteString ?? "", (response.1 as? HTTPURLResponse)?.statusCode ?? 0, String(data: response.0, encoding: .utf8))
        
    }
    
    func get<T: Codable>(request: URLRequest) async throws -> T? {
        
        var request = request
        request.httpMethod = "GET"
        
        if let token = UserDefaults.accessToken {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        let response = try await URLSession.shared.data(for: request)
        
        if
            let httpResponse = response.1 as? HTTPURLResponse,
            200 ... 299 ~= httpResponse.statusCode
        {
            let result: T = try JSONDecoder().decode(T.self, from: response.0)
            return result
        }
        
        throw HTTPError.wrongResponse("GET", response.1.url?.absoluteString ?? "", (response.1 as? HTTPURLResponse)?.statusCode ?? 0, String(data: response.0, encoding: .utf8))
    }
    
    func delete(request: URLRequest, body: Data? = nil) async throws {
        
        var request = request
        request.httpMethod = "DELETE"
        
        if let token = UserDefaults.accessToken {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        let response = try await URLSession.shared.data(for: request)
        
        if
            let httpResponse = response.1 as? HTTPURLResponse,
            200 ... 299 ~= httpResponse.statusCode
        {
            return 
        }
        
        throw HTTPError.wrongResponse("DELETE", response.1.url?.absoluteString ?? "", (response.1 as? HTTPURLResponse)?.statusCode ?? 0, String(data: response.0, encoding: .utf8))
    }
    
    func patch<T: Codable>(request: URLRequest, body: Data? = nil) async throws -> T? {
        
        var request = request
        request.httpMethod = "PATCH"
        request.httpBody = body
        
        if let token = UserDefaults.accessToken {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        let response = try await URLSession.shared.data(for: request)
        
        if
            let httpResponse = response.1 as? HTTPURLResponse,
            200 ... 299 ~= httpResponse.statusCode
        {
            let result: T = try JSONDecoder().decode(T.self, from: response.0)
            return result
        }
        
        throw HTTPError.wrongResponse("PATCH", response.1.url?.absoluteString ?? "", (response.1 as? HTTPURLResponse)?.statusCode ?? 0, String(data: response.0, encoding: .utf8))
    }
    
    private func createMultipart(for parameters: [MultiPartRequest]) -> Data {
        let boundary = "Boundary-\(UUID().uuidString)"
        let separator = "\r\n"
        var bodyData = Data()
        
        for parameter in parameters {
            let parameterName = parameter.key
            let mimeType = parameter.mimeType
            let type = parameter.type
            let data = parameter.data
            let parameterSrc = parameter.fileName ?? UUID().uuidString
            
            bodyData.append("--\(boundary + separator)")
            bodyData.append("Content-Disposition:form-data; name=\"\(parameterName)\"")
            
            if type.rawValue == "text" {
                bodyData.append("\(separator + separator)\(parameter.value)\(separator)")
            } else {
                bodyData.append("; filename=\"\(parameterSrc)\"\(separator)")
                if let mimeType {
                    bodyData.append("Content-Type: \"\(mimeType)\"\(separator + separator)")
                }
                if let data {
                    bodyData.append(data)
                }
                bodyData.append("\(separator)")
            }
        }
        
        bodyData.append("--\(boundary)--\(separator)");
        return bodyData
    }
}

enum AuthType {
    case bearer
    case basic(username: String, password: String)
}

enum HTTPError: Error {
    case wrongResponse(String, String, Int, String?)
}

enum MIMEType: String {
    case text = "text/plain"
    case html = "text/html"
    case css = "text/css"
    case javascript = "application/javascript"
    case json = "application/json"
    case xml = "application/xml"
    case pdf = "application/pdf"
    case zip = "application/zip"
    case jpeg = "image/jpeg"
    case png = "image/png"
    case gif = "image/gif"
    case mp4 = "video/mp4"
    case mpeg = "video/mpeg"
}

enum FormDataType: String {
    case text
    case boolean
    case number
    case file
    case array
    case dictionary
}

struct MultiPartRequest {
    public let fileName: String?
    public let key: String
    public let type: FormDataType
    public let mimeType: MIMEType?
    public let value: String
    public let data: Data?
    
    init(
        fileName: String?,
        key: String,
        type: FormDataType,
        mimeType: MIMEType?,
        value: String,
        data: Data?
    ) {
        self.fileName = fileName
        self.key = key
        self.type = type
        self.mimeType = mimeType
        self.value = value
        self.data = data
    }
    
    init(
        key: String,
        value: String,
        type: FormDataType,
        mimeType: MIMEType?
    ) {
        self.fileName = nil
        self.key = key
        self.type = type
        self.mimeType = mimeType
        self.value = value
        self.data = nil
    }
}
