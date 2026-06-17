import SwiftUI
import MapKit

struct MapView: View {
    // State for the map region
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Default to SF
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )
    
    var body: some View {
        ZStack {
            if #available(iOS 17.0, *) {
                // Modern MapKit for iOS 17+
                Map {
                    UserAnnotation()
                }
                .mapControls {
                    MapUserLocationButton()
                    MapCompass()
                }
            } else {
                // Fallback for older iOS versions
                Map(coordinateRegion: $region, showsUserLocation: true)
            }
        }
        .ignoresSafeArea(edges: .top)
    }
}

#Preview {
    MapView()
}
