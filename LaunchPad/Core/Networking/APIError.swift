import Foundation

enum APIError: LocalizedError {
    case badURL
    case badResponse
    case decodingFailed
    case networkError(Error)
    case noAPIKey

    var errorDescription: String? {
        switch self {
        case .badURL:
            return "Invalid URL"
        case .badResponse:
            return "Server returned an error"
        case .decodingFailed:
            return "Failed to parse response"
        case .networkError(let error):
            return error.localizedDescription
        case .noAPIKey:
            return "API key not configured"
        }
    }
}
