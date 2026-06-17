import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

struct LoginView: View {
    @StateObject private var viewModel = AuthViewModel()
    @State private var email = ""
    @State private var password = ""
    @State private var isTurkish = false
    
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground).ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Language Toggle
                HStack {
                    Spacer()
                    Button(action: {
                        isTurkish.toggle()
                        #if canImport(UIKit)
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        #endif
                    }) {
                        Text(isTurkish ? "TR" : "EN")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.secondary.opacity(0.2))
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Logo/Icon
                ZStack {
                    Circle()
                        .fill(Color.blue.opacity(0.1))
                        .frame(width: 120, height: 120)
                    Image(systemName: "wind")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                        .foregroundColor(.blue)
                }
                .padding(.bottom, 16)
                
                // Titles
                VStack(spacing: 8) {
                    Text(isTurkish ? "Hoş Geldiniz" : "Welcome")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(isTurkish ? "Hava kalitesini takip edin" : "Track air quality effortlessly")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 24)
                
                // Text Fields
                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "person.fill")
                            .foregroundColor(.secondary)
                        TextField(isTurkish ? "E-posta" : "Email", text: $email)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                    }
                    .padding()
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(16)
                    
                    HStack {
                        Image(systemName: "lock.fill")
                            .foregroundColor(.secondary)
                        SecureField(isTurkish ? "Şifre" : "Password", text: $password)
                    }
                    .padding()
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(16)
                }
                .padding(.horizontal)
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                // Login/Register Button
                Button(action: {
                    #if canImport(UIKit)
                    UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
                    #endif
                    viewModel.loginOrRegister(email: email, password: password)
                }) {
                    HStack {
                        Spacer()
                        if viewModel.isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text(isTurkish ? "Giriş Yap / Kayıt Ol" : "Login / Register")
                                .fontWeight(.bold)
                        }
                        Spacer()
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(16)
                    .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal)
                .disabled(email.isEmpty || password.isEmpty || viewModel.isLoading)
                .opacity((email.isEmpty || password.isEmpty || viewModel.isLoading) ? 0.6 : 1.0)
                
                Spacer()
            }
            .padding(.top)
        }
    }
}

#Preview {
    LoginView()
}
