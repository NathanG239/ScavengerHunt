//
//  TaskListView.swift
//  ScavengerHunt
//
//  Created by student on 9/25/25.
//

import SwiftUI

struct TaskListView: View {
    @EnvironmentObject private var store: TaskStore
    
    var body: some View {
        List {
            Section("Tasks") {
                ForEach(store.tasks) { task in
                    NavigationLink(destination: TaskDetailView(task: task)) {
                                            HStack(spacing: 12) {
                                                Circle()
                                                    .fill(task.isCompleted ? .green : .gray.opacity(0.3))
                                                    .frame(width: 12, height: 12)

                                                VStack(alignment: .leading, spacing: 4) {
                                                    Text(task.title)
                                                        .font(.headline)
                                                    Text(task.detail)
                                                        .font(.subheadline)
                                                        .foregroundStyle(.secondary)
                                                        .lineLimit(1)
                                                }

                                                Spacer()

                                                if task.isCompleted {
                                                    Image(systemName: "checkmark.seal.fill")
                                                        .foregroundStyle(.green)
                                                }
                                            }
                                            .padding(.vertical, 6)
                                        }
                                    }
                                }
                            }
                            .listStyle(.insetGrouped)
                            .navigationTitle("Scavenger Hunt")
                        }
                    }
