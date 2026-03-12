//
//  CampusViewModel.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import Foundation
internal import Combine

class CampusViewModel: ObservableObject {
    @Published var facilities: [Facility] = [
        Facility(name: "Library", location: "Old Building, Floor 2", description: "Quiet study space with books and journals.", imageName: "Lib"),
        Facility(name: "Computer Lab", location: "Old Building, Floor 3", description: "Fully equipped with modern desktop computers for student use.", imageName: "Lab"),
        Facility(name: "SIFT", location: "Old Building, Floor 5", description: "School of Information and Technology collab space.", imageName: "SIFT")
    ]
    
    @Published var courses: [Course] = [
        Course(name: "Mobile Application Development", description: "Learn to build iOS applications using Swift and SwiftUI.", lecturerName: "Bu There", lecturerImageName: "There", credits: 3, status: .inProgress),
        Course(name: "Statistics", description: "Learn Statistics and Probability for AI and data analysis.", lecturerName: "Pak Christo", lecturerImageName: "Christo", credits: 3, status: .completed),
        Course(name: "Visual Programming", description: "Learn to build android applications using Android Studio and Kotlin Compose.", lecturerName: "Pak Evan", lecturerImageName: "Evan", credits: 3, status: .upcoming)
    ]
    
    var featuredCourse: Course? {
        courses.first(where: { $0.name == "Mobile Application Development" }) ?? courses.first
    }
    
    func updateCourseStatus(courseId: UUID, newStatus: CourseStatus) {
        if let index = courses.firstIndex(where: { $0.id == courseId }) {
            courses[index].status = newStatus
        }
    }
}
