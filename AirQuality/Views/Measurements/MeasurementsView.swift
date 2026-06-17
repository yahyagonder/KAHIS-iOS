import SwiftUI

struct MeasurementsView: View {
    // Mock historical data
    let history: [SensorData] = [
        SensorData(pm25: 14, voc: 210, uv: 3),
        SensorData(pm25: 18, voc: 300, uv: 5),
        SensorData(pm25: 10, voc: 150, uv: 1),
        SensorData(pm25: 42, voc: 600, uv: 7),
        SensorData(pm25: 25, voc: 400, uv: 4)
    ]
    
    var body: some View {
        NavigationView {
            List(history) { data in
                VStack(alignment: .leading, spacing: 8) {
                    // Randomize the date slightly for the mockup timeline
                    Text(Date().addingTimeInterval(-Double.random(in: 3600...86400)), style: .time)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 16) {
                        MetricBadge(title: "PM2.5", value: "\(data.pm25)", isAlert: data.pm25 > 35)
                        MetricBadge(title: "VOC", value: "\(data.voc)", isAlert: data.voc > 500)
                        MetricBadge(title: "UV", value: "\(data.uv)", isAlert: data.uv > 5)
                    }
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("History")
        }
    }
}

struct MetricBadge: View {
    let title: String
    let value: String
    let isAlert: Bool
    
    var body: some View {
        VStack {
            Text(title)
                .font(.caption2)
                .foregroundColor(isAlert ? .red : .secondary)
            Text(value)
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(isAlert ? .red : .primary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(isAlert ? Color.red.opacity(0.1) : Color.secondary.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    MeasurementsView()
}
