# Project 1 - Scavenger Hunt

Submitted by: **Nathan Gabriel**

**Scavenger Hunt** is an app that allows users to complete tasks by attaching photos and automatically storing the location where the photo was taken.

Time spent: **75** hours spent in total

## Required Features

The following **required** functionality is completed:

- [x] App displays list of hard-coded tasks
- [x] When a task is tapped it navigates the user to a task detail view
- [x] When user adds photo to complete the tasks, it marks the task as complete
- [x] When adding photo of task, the location is added
- [x] User returns to home page (list of tasks) and the status of your task is updated to complete

The following **optional** features are implemented:

- [x] User can launch camera to snap a picture

The following **additional** features are implemented:

- [ ] (Optional) Any other features you add to improve the app

## Video Walkthrough

Here is a walkthrough of implemented user stories:
 

## Notes

Describe any challenges encountered while building the app:
- Handling `CLLocationCoordinate2D` with SwiftUI’s `Map` since it doesn’t conform to `Equatable`/`Identifiable` by default.
- Fixing model errors with `TaskItem` so it conformed to `Hashable/Equatable`.
- Debugging SwiftUI `NavigationStack` vs `NavigationView`.

## License

    Copyright [2025] [Nathan Gabriel]

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
