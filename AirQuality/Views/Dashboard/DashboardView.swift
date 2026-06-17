import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

struct DashboardView: View {
    @StateObject private var viewModel = DashboardViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            // Custom Navigation Bar
            HStack {
                Text("")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                Button(action: {
                    viewModel.isWifiConnected.toggle()
                    triggerHaptic()
                }) {
                    Image(systemName: viewModel.isWifiConnected ? "wifi" : "wifi.slash")
                        .foregroundColor(viewModel.isWifiConnected ? .blue : .gray)
                        .padding(8)
                        .background(Color.secondary.opacity(0.1))
                        .clipShape(Circle())
                }
                
                Button(action: {
                    viewModel.notificationsEnabled.toggle()
                    triggerHaptic()
                }) {
                    Image(systemName: viewModel.notificationsEnabled ? "bell.fill" : "bell.slash.fill")
                        .foregroundColor(viewModel.notificationsEnabled ? .blue : .gray)
                        .padding(8)
                        .background(Color.secondary.opacity(0.1))
                        .clipShape(Circle())
                }
            }
            .padding(.horizontal)
            .padding(.top, 10)
            
            // Greeting & Overall Status
            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome,")
                    .font(.title)
                    .fontWeight(.bold)
                
                HStack {
                    Text("Overall Air Quality:")
                        .foregroundColor(.secondary)
                    Text(viewModel.overallStatus)
                        .fontWeight(.semibold)
                        .foregroundColor(viewModel.pm25Severity.color)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            
            TabView {
                MetricCardView(
                    title: "PM2.5",
                    value: "\(viewModel.sensorData.pm25)",
                    unit: "µg/m³",
                    icon: "aqi.medium",
                    severity: viewModel.pm25Severity
                )
                
                MetricCardView(
                    title: "VOC",
                    value: "\(viewModel.sensorData.voc)",
                    unit: "ppb",
                    icon: "wind",
                    severity: viewModel.vocSeverity
                )
                
                MetricCardView(
                    title: "UV Index",
                    value: "\(viewModel.sensorData.uv)",
                    unit: "Index",
                    icon: "sun.max.fill",
                    severity: viewModel.uvSeverity
                )
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
            .frame(height: 250)
            
            Spacer()
        }
    }
    
    private func triggerHaptic() {
        #if canImport(UIKit)
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        #endif
    }
}

// Reusable Card Subview
struct MetricCardView: View {
    let title: String
    let value: String
    let unit: String
    let icon: String
    let severity: DashboardViewModel.Severity
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .foregroundColor(severity.color)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)
            
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(value)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundColor(severity.color)
                Text(unit)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(severity.backgroundColor)
        .cornerRadius(24)
        .padding(.horizontal, 24)
        .padding(.bottom, 40) // Make room for page indicators
        .shadow(color: severity.color.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    DashboardView()
}
