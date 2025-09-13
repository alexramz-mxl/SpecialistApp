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

struct CategoryView: View {
    let specialist: Specialist
    
    var body: some View {
        HStack {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 40)
                .clipShape(.circle)
                .foregroundStyle(Color.background)
            
            VStack (alignment: .leading) {
                Text("Name")
                    .font(.headline)
                    .foregroundStyle(Color.background)
                
                Text("Specialty")
                    .font(.caption)
                
                Text("$000.00 - $000.00")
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
                        .cornerRadius(10)
                }
                
            }
        }
        .frame(width: .infinity, height: 100)
        .padding(.horizontal, 20)
        .background(Color.white.opacity(0.8))
    }
}

#Preview {

    //CategoryView(specialists: specialists[0])
}
