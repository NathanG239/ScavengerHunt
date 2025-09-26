//
//  Models.swift
//  ScavengerHunt
//
//  Created by student on 9/25/25.
//

import Foundation
import CoreLocation
import UIKit

struct TaskItem: Identifiable, Hashable, Equatable {
    let id: UUID
    var title: String
    var detail: String
    var isCompleted: Bool
    var attachedImage: UIImage?
    var coordinate: CLLocationCoordinate2D?

    init(id: UUID = UUID(),
         title: String,
         detail: String,
         isCompleted: Bool = false,
         attachedImage: UIImage? = nil,
         coordinate: CLLocationCoordinate2D? = nil) {
        self.id = id
        self.title = title
        self.detail = detail
        self.isCompleted = isCompleted
        self.attachedImage = attachedImage
        self.coordinate = coordinate
    }

    // Compare/hash by id so UIImage doesn't matter
    static func == (lhs: TaskItem, rhs: TaskItem) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
