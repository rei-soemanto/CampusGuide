//
//  FacilityDetailView.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct FacilityDetailView: View {
    let facility: Facility
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(facility.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .clipped()
                    .cornerRadius(12)
                
                Text(facility.name)
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Location: \(facility.location)")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.secondary)
                
                Divider()
                
                Text(facility.description)
                    .font(.body)
            }
            .padding(6)
        }
        .navigationTitle("Facility Detail")
    }
}

#Preview {
    NavigationStack {
        FacilityDetailView(
            facility: Facility(
                name: "Library",
                location: "Old Building, Floor 2",
                description: "Quiet study space with books and journals.",
                imageName: "Lib"
            )
        )
    }
}
