//
//  ScavengerHuntApp.swift
//  ScavengerHunt
//
//  Created by student on 9/25/25.
//

import SwiftUI

@main
struct ScavengerHuntApp: App {
    @StateObject private var store = TaskStore()
    
    var body: some Scene {
        WindowGroup {
            NavigationView{
                TaskListView()
                    .environmentObject(store)
                
            }
        }
    }
}

