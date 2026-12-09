// UsersAPIClient.swift

import Foundation


protocol UserAPIClientFetching {
    func fetchUsers() async throws -> [User]
}

struct UsersAPIClient : UserAPIClientFetching {

    private static let endpoint = URL(string: "https://jsonplaceholder.typicode.com/users")

    func fetchUsers() async throws -> [User] {

        guard let url = UsersAPIClient.endpoint else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let userResponse = try JSONDecoder().decode([User].self, from: data)
        return userResponse
    }
}
