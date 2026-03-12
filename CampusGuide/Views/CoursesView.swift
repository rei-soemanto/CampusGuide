//
//  CoursesView.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

import SwiftUI

struct CoursesView: View {
    @EnvironmentObject var viewModel: CampusViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.courses) { course in
                        NavigationLink(destination: CourseDetailView(course: course)) {
                            HStack {
                                Image(course.lecturerImageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 80, height: 80)
                                    .clipShape(Circle())
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(course.name)
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                    Text(course.lecturerName)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                StatusBadge(status: course.status)
                            }
                            .padding()
                            .background(Color(UIColor.systemGray6))
                            .cornerRadius(12)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .background(Color.white)
            .navigationTitle("Courses")
        }
    }
}

#Preview {
    CoursesView()
        .environmentObject(CampusViewModel())
}
