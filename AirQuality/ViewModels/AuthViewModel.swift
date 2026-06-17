import SwiftUI
import Combine
import Foundation
import FirebaseAuth

class AuthViewModel: ObservableObject {
    @Published var userSession: FirebaseAuth.User?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    init() {
        self.userSession = Auth.auth().currentUser
        
        Auth.auth().addStateDidChangeListener { [weak self] _, user in
            self?.userSession = user
        }
    }
    
    func loginOrRegister(email: String, password: String) {
        isLoading = true
        errorMessage = nil
        
        // Attempt to sign in first
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            if let error = error {
                let nsError = error as NSError
                // If user doesn't exist, try creating the account
                if nsError.code == AuthErrorCode.userNotFound.rawValue {
                    self?.register(email: email, password: password)
                } else {
                    self?.isLoading = false
                    self?.errorMessage = error.localizedDescription
                }
            } else {
                self?.isLoading = false
            }
        }
    }
    
    private func register(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            self?.isLoading = false
            if let error = error {
                self?.errorMessage = error.localizedDescription
            }
        }
    }
    
    func signOut() {
        do {
            try Auth.auth().signOut()
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}
