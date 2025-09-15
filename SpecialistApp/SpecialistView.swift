//
//  CategoryView.swift
//  SpecialistApp
//
//  Created by uvminstaller on 09/09/25.
//

import SwiftUI

struct Specialist: Identifiable {
    var id: UUID = UUID()
    var name: String
    let specialty: String
    let salaryRange: String
    let rating: Double
    let image: String
}

struct SpecialistView: View {
    let specialist: Specialist
    
    var body: some View {
        HStack {
            Image(specialist.image)
                .resizable()
                .scaledToFit()
                .frame(width: 40)
                .clipShape(.circle)
                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                .shadow(radius: 3)
                .foregroundStyle(Color.background)
            
            VStack (alignment: .leading) {
                Text(specialist.name)
                    .font(.headline)
                    .foregroundStyle(Color.background)
                
                Text(specialist.specialty)
                    .font(.caption)
                
                Text(specialist.salaryRange)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            
            Spacer()
            
            VStack {
                
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                    
                    Text(String(specialist.rating))
                        .font(.caption)
                        .fontWeight(.bold)
                }
                
                Button(action: {}) {
                    Text("Book Now!")
                        .foregroundStyle(.white)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                        .background(Color.background)
                        .cornerRadius(7)
                }
                
            }
        }
        .frame(width: .infinity, height: 100)
        .padding(.horizontal, 20)
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
        .shadow(radius: 3)
    }
}

#Preview {

    //CategoryView(specialists: specialists[0])
}
