//
//  CategoryView.swift
//  SpecialistApp
//
//  Created by uvminstaller on 13/09/25.
//

import SwiftUI

struct Category: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
}

struct CategoryView: View {
    let category: Category
    
    var body: some View {
        VStack(spacing: 8) {
                Circle()
                    .fill(Color.white.opacity(0.5))
                    .frame(width: 70, height: 70)
                    .overlay(
                
                Image(systemName: category.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                    .foregroundColor(.background)
            )
            
            Text(category.name)
                .font(.caption)
                .foregroundColor(.white)
            }
        }
    }

#Preview {
    CategoryView(
        category: Category(name: "Eyebrows", icon: "eye")
    )
}
