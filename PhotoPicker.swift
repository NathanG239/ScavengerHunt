//
//  PhotoPicker.swift
//  ScavengerHunt
//
//  Created by student on 9/25/25.
//

import SwiftUI
import PhotosUI
import Photos
import CoreLocation

struct PhotoPicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Binding var coordinate: CLLocationCoordinate2D?
    var onFinish: (UIImage?, CLLocationCoordinate2D?) -> Void
    
    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration(photoLibrary: .shared())
        config.filter = .images
        config.selectionLimit = 1
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    final class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: PhotoPicker
        init(_ parent: PhotoPicker) { self.parent = parent }
        
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            picker.dismiss(animated: true)
            guard let result = results.first else {
                parent.onFinish(nil, nil)
                return
            }
            
            var fetchedCoordinate: CLLocationCoordinate2D? = nil
            if let assetId = result.assetIdentifier {
                let assets = PHAsset.fetchAssets(withLocalIdentifiers: [assetId], options: nil)
                if let asset = assets.firstObject, let loc = asset.location?.coordinate {
                    fetchedCoordinate = loc
                }
            }
            
            if result.itemProvider.canLoadObject(ofClass: UIImage.self) {
                result.itemProvider.loadObject(ofClass: UIImage.self) { [weak self] object, error in
                    guard let self else { return }
                    DispatchQueue.main.async {
                        if let img = object as? UIImage {
                            self.parent.image = img
                            self.parent.coordinate = fetchedCoordinate
                            self.parent.onFinish(img, fetchedCoordinate)
                        } else {
                            self.parent.onFinish(nil, fetchedCoordinate)
                        }
                    }
                }
            } else {
                parent.onFinish(nil, fetchedCoordinate)
            }
        }
    }
}
