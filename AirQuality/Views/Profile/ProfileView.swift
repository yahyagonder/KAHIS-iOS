import SwiftUI
import FirebaseAuth

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Account Info")) {
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.secondary)
                        Text(authViewModel.userSession?.email ?? "Unknown User")
                    }
                }
                
                Section {
                    Button(action: {
                        #if canImport(UIKit)
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        #endif
                        authViewModel.signOut()
                    }) {
                        HStack {
                            Spacer()
                            Text("Logout")
                                .fontWeight(.bold)
                                .foregroundColor(.red)
                            Spacer()
                        }
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(AuthViewModel())
}
