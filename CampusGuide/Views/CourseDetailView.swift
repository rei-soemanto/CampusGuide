//
//  CourseDetailView.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct CourseDetailView: View {
    let course: Course
    @State private var showingUpdateSheet = false
    
    var body: some View {
        VStack(spacing: 10) {
            Text(course.name)
                .font(.title2)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding()
            
            StatusBadge(status: course.status)
            
            Image(course.lecturerImageName)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(Circle())
            
            Text(course.lecturerName)
                .font(.headline)
            
            Text("Lecturer")
                .font(.caption)
                .foregroundColor(.secondary)
            
            HStack {
                Text("Credits")
                Spacer()
                Text("\(course.credits)")
            }
            .padding()
            .background(Color(UIColor.secondarySystemBackground))
            .cornerRadius(10)
            .padding()
            
            Button(action: {
                showingUpdateSheet = true
            }) {
                Text("More Information")
                    .padding(8)
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(20)
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .padding(.top)
        .navigationTitle("Course Detail")
        .fullScreenCover(isPresented: $showingUpdateSheet) {
            UpdateStatusSheet(course: course)
        }
    }
}

#Preview {
    CourseDetailView(
        course: Course(
            name: "Mobile Application Development",
            description: "Learn to build iOS applications using Swift and SwiftUI.",
            lecturerName: "Bu. There",
            lecturerImageName: "There",
            credits: 3,
            status: .inProgress
        )
    )
    .environmentObject(CampusViewModel())
}
