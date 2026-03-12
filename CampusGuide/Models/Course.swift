//
//  Course.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

enum CourseStatus: String, CaseIterable {
    case upcoming = "Upcoming"
    case inProgress = "In Progress"
    case completed = "Completed"
    
    var color: Color {
        switch self {
        case .upcoming: return .blue
        case .inProgress: return .orange
        case .completed: return .green
        }
    }
}

struct Course: Identifiable {
    let id = UUID()
    var name: String
    var description: String
    var lecturerName: String
    var lecturerImageName: String
    var credits: Int
    var status: CourseStatus
}

struct Facility: Identifiable {
    let id = UUID()
    var name: String
    var location: String
    var description: String
    var imageName: String
}
