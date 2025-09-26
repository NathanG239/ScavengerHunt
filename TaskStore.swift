//
//  TaskStore.swift
//  ScavengerHunt
//
//  Created by student on 9/25/25.
//

import Foundation
import CoreLocation
import UIKit

final class TaskStore: ObservableObject {
    @Published var tasks: [TaskItem] = [
        TaskItem(title: "Campus Landmark", detail: "Attach a photo of the FIU seal."),
        TaskItem(title: "Food Spot", detail: "Find a popular food spot."),
        TaskItem(title: "Green Library", detail: "Upload a pic of you in the Green Library."),
        TaskItem(title: "Art on Campus", detail: "Take a photo of a prominent statue.")
    ]
    
    func updateTask(_ task: TaskItem, image: UIImage?, coordinate: CLLocationCoordinate2D?) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id}) else { return }
        
        tasks[idx].attachedImage = image
        tasks[idx].coordinate = coordinate
        tasks[idx].isCompleted = (image != nil)
}
}
