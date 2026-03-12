//
//  FacilitiesView.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct FacilitiesView: View {
    @EnvironmentObject var viewModel: CampusViewModel
    
    var body: some View {
        NavigationStack {
            List(viewModel.facilities) { facility in
                NavigationLink(destination: FacilityDetailView(facility: facility)) {
                    HStack {
                        Image(systemName: "building.2.fill")
                            .foregroundColor(.blue)
                            .frame(width: 20)
                        VStack(alignment: .leading) {
                            Text(facility.name).font(.headline)
                            Text(facility.location).font(.caption).foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Facilities")
        }
    }
}

#Preview {
    FacilitiesView()
        .environmentObject(CampusViewModel())
}
