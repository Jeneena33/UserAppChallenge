//
//  Untitled.swift
//  QantasCodeChallenge
//
//  Created by Micah Napier on 12/12/2025.
//

import Foundation
import Testing
@testable import UserApp


@MainActor
struct UsersViewModelTests {

    // MARK: - Starting state

    @Test func startIdle() {
        let viewModel = UsersViewModel(apiClient: FakeUsersAPIClient())
        #expect(viewModel.state.isIdle)
    }

    // MARK: - Single API call ignoring multiple same Load API calls

    @Test func loadUsersSingleAPICall() async {
        let client = FakeUsersAPIClient()
        client.users = [makeUser(id: 1)]
        let viewModel = UsersViewModel(apiClient: client)

        // Both calls start before the first fetch finishes
        async let first: Void = viewModel.load()
        async let second: Void = viewModel.load()
        _ = await (first, second)

        #expect(client.callCount == 1)
        #expect(viewModel.state.loadedUserIDs == [1])
    }


    // MARK: - Load Users Success

    @Test func loadUsersSuccess () async {
        let client = FakeUsersAPIClient()
        client.users = [makeUser(id: 112), makeUser(id: 113)]

        let viewModel = UsersViewModel(apiClient: client)
        await viewModel.load()

        #expect(viewModel.state.loadedUserIDs == [112,113])
    }

    // MARK: - Load Users Failure

    @Test func loadingUsersWithError() async {
        let client = FakeUsersAPIClient()
        client.error = FakeError()

        let viewModel = UsersViewModel(apiClient: client)
        await viewModel.load()

        #expect(viewModel.state.isFailed)
    }

    // MARK: - Refresh Users Success

    @Test func refreshUsersSuccess() async {
        let client = FakeUsersAPIClient()
        client.users = [ makeUser(id: 1)]
        let viewModel = UsersViewModel(apiClient: client)
        await viewModel.load()

        client.users = [makeUser(id: 2)]
        await viewModel.load()

        #expect(viewModel.state.loadedUserIDs == [2] )
    }

    @Test func refreshUsersError() async {
        let client = FakeUsersAPIClient()
        client.users = [ makeUser(id: 1)]
        let viewModel = UsersViewModel(apiClient: client)
        await viewModel.load()

        client.error = FakeError()
        await viewModel.load()

        #expect(viewModel.state.isFailed )
    }

    // MARK: - Recovering after a failure

    @Test func refreshAfterFailureLeadsSuccess() async {
        let client = FakeUsersAPIClient()
        client.error = FakeError()
        let viewModel = UsersViewModel(apiClient: client)
        await viewModel.load()

        #expect(viewModel.state.isFailed)

        client.error = nil
        client.users = [makeUser(id: 1)]
        await viewModel.load()

        #expect(viewModel.state.loadedUserIDs == [1] )
    }

}

private final class FakeUsersAPIClient : UserAPIClientFetching {

    var users: [User] = []
    var error: Error?
    var callCount = 0

    func fetchUsers() async throws -> [User] {
        callCount += 1
        await Task.yield()
        if let error {
            throw error
        }
        return users
    }
}

private struct FakeError: Error {}

private func makeUser(id: Int) -> User {
    User(
        id: id,
        name: "User \(id)",
        username: "user\(id)",
        email: "user\(id)@example.com",
        phone: "555-0100",
        website: "example.com",
        address: Address(
            street: "Main St",
            suite: "Apt 1",
            city: "Gwenborough",
            zipcode: "4000",
            geo: Geo(lat: "-10.333", lng: "10.333")
        ),
        company: Company(name: "Acme", catchPhrase: "Things", bs: "synergy")
    )
}


private extension UsersState {
    var loadedUserIDs: [Int]? {
        if case .loaded(let users) = self {
            return users.map(\.id)
        }
        return nil
    }

    var isIdle: Bool {
        if case .idle = self { return true }
        return false
    }


    var isFailed: Bool {
        if case .failed = self { return true }
        return false
    }
}
