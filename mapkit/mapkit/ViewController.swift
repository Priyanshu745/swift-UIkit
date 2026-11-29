import UIKit
import MapKit

class ViewController: UIViewController,
                      MKMapViewDelegate {

    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var locationLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        mapView.delegate = self

        let coordinate = CLLocationCoordinate2D(
            latitude: 30.7333,
            longitude: 76.7794
        )

        let region = MKCoordinateRegion(
            center: coordinate,
            latitudinalMeters: 5000,
            longitudinalMeters: 5000
        )

        mapView.setRegion(
            region,
            animated: true
        )

        let annotation = MKPointAnnotation()

        annotation.coordinate = coordinate
        annotation.title = "Chandigarh"
        annotation.subtitle = "City Beautiful"

        mapView.addAnnotation(annotation)
    }

    func mapViewDidChangeVisibleRegion(
        _ mapView: MKMapView
    ) {

        let latitude =
            mapView.centerCoordinate.latitude

        let longitude =
            mapView.centerCoordinate.longitude

        locationLabel.text =
            "Latitude: \(latitude)\nLongitude: \(longitude)"
    }
}
