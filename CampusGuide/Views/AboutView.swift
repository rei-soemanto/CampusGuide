//
//  AboutView.swift
//  CampusGuide
//
//  Created by Rei Soemanto on 12/03/26.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "info.circle.fill")
                    .resizable()
                    .frame(width: 60, height: 60)
                    .foregroundColor(.blue)
                
                Text("Campus Guide App")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Mobile Application Development")
                    .foregroundColor(.secondary)
                
                Text("Rei Putra Soemanto")
                    .foregroundColor(.secondary)
                
                Text("0706012410060")
                    .foregroundColor(.secondary)
                
                Text("Exercise Week 5 - Navigation Pt.2")
                    .foregroundColor(.secondary)
                
                Text("Built using SwiftUI with MVVM architecture.")
                    .multilineTextAlignment(.center)
                    .padding()
                
                Spacer()
            }
            .padding(.top, 40)
        }
    }
}

#Preview {
    AboutView()
}
