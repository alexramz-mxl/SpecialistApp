//
//  ContentView.swift
//  SpecialistApp
//
//  Created by uvminstaller on 09/09/25.
//

import SwiftUI

struct ContentView: View {
    
    
    let specialists: [Specialist] = [
        Specialist(name:"Alexa Castro", specialty:"Lashes", salaryRange: "$100 - $200", rating: 4.99, image: "person"),
        Specialist(name:"Sofía Rivera", specialty:"Lashes", salaryRange: "$100 - $200", rating: 4.99, image: "person"),
        Specialist(name:"Jeniffer James", specialty:"Lashes", salaryRange: "$100 - $200", rating: 4.99, image: "person"),
    ]
    
    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea() //Makes it cover the whole screen
            
            // Mark: - Title and search box
            VStack {
                Text("Find Your \n Beatuty Specialist")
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
            VStack {
                
                //MARK: -Categories
                VStack {
                    
                }//End Categories
                
                //MARK: - TOP Specialist
                
                    Text("Top Specialists")
                        .font(.headline)
                        .fontWeight(.bold)
                
                ScrollView {
                    VStack (spacing: 30) {
                        ForEach(specialists) { specialist in
                            CategoryView(specialist: specialist)
                        }
                    }
                }
            }
        }// End ZStack - Background Color
    }//End Body
}// End content view

#Preview {
    ContentView()
}
