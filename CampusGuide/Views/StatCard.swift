//
//  StatCard.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct StatCard: View {
    let title: String
    let count: Int
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title)
            Text("\(count)")
                .font(.title2).bold()
            Text(title)
                .font(.caption)
        }
        .foregroundColor(.white)
        .frame(maxWidth: .infinity, maxHeight: 100)
        .padding(.vertical, 20)
        .background(color)
        .cornerRadius(12)
    }
}

#Preview {
    StatCard(
        title: "Courses",
        count: 3,
        icon: "book.fill",
        color: .blue
    )
    .padding()
}
