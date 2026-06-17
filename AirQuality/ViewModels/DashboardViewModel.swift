import Foundation
import Combine
import SwiftUI

class DashboardViewModel: ObservableObject {
    
    @Published var sensorData: SensorData
    @Published var username: String = "User"
    @Published var isWifiConnected: Bool = true
    @Published var notificationsEnabled: Bool = true
    
    init() {
        // Initial mock data for display
        self.sensorData = SensorData(pm25: 22, voc: 300, uv: 4)
    }
    
    var overallStatus: String {
        let pm = sensorData.pm25
        if pm <= 12 { return "Fresh" }
        else if pm <= 35 { return "Moderate" }
        else { return "Poor" }
    }
    
    var pm25Severity: Severity {
        let pm = sensorData.pm25
        if pm <= 12 { return .good }
        else if pm <= 35 { return .warning }
        else { return .danger }
    }
    
    var vocSeverity: Severity {
        let voc = sensorData.voc
        if voc <= 200 { return .good }
        else if voc <= 500 { return .warning }
        else { return .danger }
    }
    
    var uvSeverity: Severity {
        let uv = sensorData.uv
        if uv <= 2 { return .good }
        else if uv <= 5 { return .warning }
        else { return .danger }
    }
    
    enum Severity {
        case good, warning, danger
        
        var color: Color {
            switch self {
            case .good: return .green
            case .warning: return .orange
            case .danger: return .red
            }
        }
        
        var backgroundColor: Color {
            color.opacity(0.15)
        }
    }
}
