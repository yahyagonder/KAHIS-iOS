import Foundation

struct SensorData: Codable, Identifiable {
    var id: UUID = UUID()
    let pm25: Int
    let voc: Int
    let uv: Int
}
