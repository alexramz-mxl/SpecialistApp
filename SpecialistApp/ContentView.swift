//
//  ContentView.swift
//  SpecialistApp
//
//  Created by uvminstaller on 09/09/25.
//

import SwiftUI

struct ContentView: View {
    
    
    let specialists: [Specialist] = [
        Specialist(name:"Alexa Castro", specialty:"Lashes", salaryRange: "$100 - $200", rating: 4.90, image: "alexa"),
        Specialist(name:"Sofía Rivera", specialty:"Waxing", salaryRange: "$200 - $400", rating: 4.80, image: "sofia"),
        Specialist(name:"Jeniffer James", specialty:"Makeup", salaryRange: "$299 - $599", rating: 4.70, image: "jeniffer"),
        Specialist(name:"Jordana Smith", specialty:"Hair", salaryRange: "$200 - $400", rating: 4.50, image: "jordana"),
        Specialist(name:"Kim Stark", specialty:"Massage", salaryRange: "$299 - $599", rating: 4.80, image: "kim"),
        Specialist(name:"Sasha Hamilton", specialty:"Manicure, pedicure", salaryRange: "$299 - $399", rating: 4.90, image: "sasha"),
    ]
    
    let categories: [Category] = [
        Category(name:"Lashes", icon: "eyebrow"),
        Category(name:"Makeup", icon: "wand.and.sparkles.inverse"),
        Category(name:"Waxing", icon: "star"),
        Category(name:"Manicure", icon: "hands.and.sparkles"),
        Category(name:"Hair", icon: "wind.snow"),
        Category(name:"Spa", icon: "bubbles.and.sparkles"),
        Category(name:"Pedicure", icon: "shoeprints.fill"),
    ]
    
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.background.opacity(1.0),
                    Color.background.opacity(0.0)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea() //Makes it cover the whole screen
            VStack{
            // Mark: - Title and search box
                VStack(spacing:20) {
                    Text("Find Your \n Beauty Specialist")
                        .font(.title)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                    
                    TextField("Search for Beauty Specialist...", text: .constant(""))
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                    
                }//End title and search box
                .padding(.horizontal, 20)
                .padding(.top, 60)
                // MARK: Categories and Soecialist
                
                //MARK: -Categories
                VStack(alignment: .leading, spacing:10) {
                    HStack {
                        Text("CATEGORIES")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(Color.white)
                        
                        Spacer()
                        
                        NavigationLink(destination: EmptyView()) {
                            Text("See all")
                                .foregroundStyle(Color.white)
                                .font(.headline)
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(categories) { category in
                                CategoryView(category: category)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                //MARK: - TOP Specialist
                VStack(alignment: .leading, spacing:10) {
                    Text("Top Specialists")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 120)
                    
                    ScrollView {
                        VStack (spacing: 30) {
                            ForEach(specialists) { specialist in
                                SpecialistView(specialist: specialist)
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }// End ZStack - Background Color
                Spacer()
                }//End Body
        }// End content view
    }
}
#Preview {
    ContentView()
}
