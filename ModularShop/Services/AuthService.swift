//
//  AuthService.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

final class AuthService {
    private let networkManager: NetworkServiceProtocol
    
    init(networkManager: NetworkServiceProtocol) {
        self.networkManager = networkManager
    }
    
    func start() async throws -> Bool {
        var isSessionExists: Bool = false
        AppToken.bearerToken = KeychainHelper.load(key: "appToken") ?? ""
        do {
            isSessionExists = try await checkSession()
            return isSessionExists
        } catch {
#if DEBUG
            print("Error unauthenticated:", error)
#endif
            throw error
        }
    }
    
    func logIn(with id: String, and password: String) async throws -> MemberModel? {
        let params = LoginParams(login: id, password: password)
        let router = AuthenticationPostLoginRouter(params: params)
        
        do {
            let response = try await networkManager.requestWithRetry(router,
                                                                     type: APIResponse<AuthenticationLoginResponse>.self,
                                                                     maxRetries: 3,
                                                                     useCache: false)
            return response.data?.member
        } catch {
#if DEBUG
            print("Error:", error)
#endif
            throw error
        }
    }
    
    func logOut() async throws {
        do {
            _ = try await networkManager.requestWithRetry(AuthenticationDeleteSessionRouter(),
                                                          type: APIResponse<AuthenticationBackendResponse>.self,
                                                          maxRetries: 3,
                                                          useCache: false)
        } catch {
#if DEBUG
            print("Error:", error)
#endif
            throw error
        }
    }
    
    func openSession() async {
        let sessionParams = SessionParams(applicationToken: ProcessInfo.processInfo.environment["APPLICATION_TOKEN"] ?? "DEMO_TOKEN_SET_AT_RUNTIME", deliveryId: "RU", language: "ru", notificationToken: "notificationToken")
        
        do {
            let response = try await networkManager.requestWithRetry(AuthenticationPostSessionRouter(params: sessionParams),
                                                                     type: AuthenticationSessionResponse.self,
                                                                     maxRetries: 3,
                                                                     useCache: false)
            
            AppToken.bearerToken = response.data.tokenType + " " + response.data.accessToken
            KeychainHelper.save(key: "appToken", value: AppToken.bearerToken)
        } catch {
#if DEBUG
            print("Error openSession:", error)
#endif
        }
    }
    
    private func checkSession() async throws -> Bool {
        let checkSessionRouter = AuthenticationCheckSessionRouter()
        do {
            _ = try await networkManager.requestWithRetry(checkSessionRouter,
                                                          type: APIResponse<AuthenticationLoginResponse>.self,
                                                          maxRetries: 3,
                                                          useCache: false)
            return true
        } catch {
#if DEBUG
            print("Error:", error)
#endif
            KeychainHelper.delete(key: "appToken")
            throw error
        }
    }
}
