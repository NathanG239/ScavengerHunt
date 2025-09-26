//
//  TaskDetailView.swift
//  ScavengerHunt
//
//  Created by student on 9/25/25.
//

import SwiftUI
import MapKit
import CoreLocation
import UIKit



// Make coordinates Equatable so .onChange(of: pickedCoordinate) compiles
extension CLLocationCoordinate2D: Equatable {
    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }
}


struct IdentifiableCoordinate: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}


struct TaskDetailView: View {
    @EnvironmentObject private var store: TaskStore
    var task: TaskItem

    @State private var pickedImage: UIImage?
    @State private var pickedCoordinate: CLLocationCoordinate2D?
    @State private var showPickerSheet = false
    @State private var useCamera = false
    @State private var showSourceActionSheet = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Photo Location")
                .font(.headline)

            if let coord = pickedCoordinate ?? task.coordinate {
                let item = IdentifiableCoordinate(coordinate: coord)

                Map(
                    coordinateRegion: Binding(
                        get: {
                            MKCoordinateRegion(
                                center: coord,
                                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                            )
                        },
                        set: { _ in }
                    ),
                    annotationItems: [item]
                ) { c in
                    MapMarker(coordinate: c.coordinate)
                }
                .frame(height: 260)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                ContentUnavailableView(
                    "No Location Found",
                    systemImage: "mappin.slash.circle",
                    description: Text("Select a photo with location metadata.")
                )
            }
        }
        .padding()
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog("Select Source", isPresented: $showSourceActionSheet) {
            Button("Photo Library") { useCamera = false; showPickerSheet = true }
            Button("Camera") { useCamera = true; showPickerSheet = true }
            Button("Cancel", role: .cancel) {}
        }
        .sheet(isPresented: $showPickerSheet) {
            if useCamera {
                CameraPicker(image: $pickedImage, onFinish: handlePickedCamera)
                    .ignoresSafeArea()
            } else {
                PhotoPicker(
                    image: $pickedImage,
                    coordinate: $pickedCoordinate,
                    onFinish: handlePickedLibrary
                )
                .ignoresSafeArea()
            }
        }
        .onChange(of: pickedImage) { _ in commitIfPossible() }
        .onChange(of: pickedCoordinate) { _ in commitIfPossible() }
    }

    private func commitIfPossible() {
        if pickedImage != nil {
            store.updateTask(
                task,
                image: pickedImage,
                coordinate: pickedCoordinate ?? task.coordinate
            )
        }
    }

    private func handlePickedLibrary(_ image: UIImage?, _ coordinate: CLLocationCoordinate2D?) {
        pickedImage = image
        pickedCoordinate = coordinate
    }

    private func handlePickedCamera(_ image: UIImage?) {
        pickedImage = image
    }
}
