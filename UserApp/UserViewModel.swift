// UsersViewModel.swift

import Foundation
import Combine

enum UsersState {
    case idle
    case loading
    case refreshing([User])
    case loaded([User])
    case failed(Error)
}

@MainActor
final class UsersViewModel: ObservableObject {
    @Published private(set) var state: UsersState = .idle

    private let apiClient: UserAPIClientFetching

    init(apiClient: UserAPIClientFetching) {
        self.apiClient = apiClient
    }

    func load() async {

        let previousState = state

        switch state {
        case .loading, .refreshing:
            return
        case .loaded(let users):
            state = .refreshing(users)
        case .idle, .failed:
            state = .loading
        }


        do {
//            try await Task.sleep(for: .seconds(3))
            let users = try await apiClient.fetchUsers()
            state = .loaded(users)
        }
        // Cancelled (e.g. the view disappeared)
        catch where Task.isCancelled {
            // Restore the previous state rather than showing an error
            state = previousState
        }
        catch {
            state = .failed(error)
        }
    }


}

