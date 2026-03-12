//
//  StatusBadge.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct StatusBadge: View {
    let status: CourseStatus
    
    var body: some View {
        Text(status.rawValue)
            .font(.caption2)
            .fontWeight(.bold)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(status.color)
            .foregroundColor(.white)
            .cornerRadius(8)
    }
}

#Preview {
    VStack(spacing: 10) {
        StatusBadge(status: .upcoming)
        StatusBadge(status: .inProgress)
        StatusBadge(status: .completed)
    }
}
