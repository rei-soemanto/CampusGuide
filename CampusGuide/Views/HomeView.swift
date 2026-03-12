//
//  HomeView.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: CampusViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .center, spacing: 20) {
                    Text("Campus Guide")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Explore facilities and track your courses.")
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 16,) {
                        StatCard(title: "Courses", count: viewModel.courses.count, icon: "book.fill", color: .blue)
                        StatCard(title: "Facilities", count: viewModel.facilities.count, icon: "building.2.fill", color: .green)
                    }
                    
                    if let featured = viewModel.featuredCourse {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Featured Course")
                                .font(.subheadline)
                                .fontWeight(.bold)
                            Text(featured.name)
                                .font(.headline)
                            Text(featured.description)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(12)
                    }
                }
                .padding()
            }
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(CampusViewModel())
}
