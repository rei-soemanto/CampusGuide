//
//  UpdateStatusSheet.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct UpdateStatusSheet: View {
    let course: Course
    @EnvironmentObject var viewModel: CampusViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            Text(course.name)
                .font(.largeTitle)
                .multilineTextAlignment(.center)
            
            Text(course.description)
                .font(.headline)
                .multilineTextAlignment(.leading)
                .padding()
            
            Text("Current Status: \(course.status.rawValue)")
                .font(.headline)
            
            Divider()
            
            Text("Update Status")
                .font(.default)
            
            ForEach(CourseStatus.allCases, id: \.self) { status in
                Button(action: {
                    viewModel.updateCourseStatus(courseId: course.id, newStatus: status)
                    dismiss()
                }) {
                    Text("Mark as \(status.rawValue)")
                        .font(.default)
                        .foregroundColor(.blue)
                }
            }
            
            Divider()
            
            Button("Close") {
                dismiss()
            }
            .foregroundColor(.blue)
            
            Spacer()
        }
        .padding(.top, 40)
        .presentationDetents([.medium])
    }
}

#Preview {
    UpdateStatusSheet(
        course: Course(
            name: "Mobile Application Development",
            description: "Learn to build iOS applications using Swift and SwiftUI.",
            lecturerName: "Bu. There",
            lecturerImageName: "person.circle.fill",
            credits: 3,
            status: .inProgress
        )
    )
    .environmentObject(CampusViewModel())
}
