//
//  ContentView.swift
//  clothing_sence_app
//
//  Created by CDMI on 05/03/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showLogo = false
    @State private var moveLogo = false
    @State private var showBrands = false
    @State private var showText = false
    @State private var goNext = false
    var body: some View {
        NavigationStack {
            ZStack{
                Image("background")
                    .resizable()
                    .ignoresSafeArea()
                Image("logo")
                    .scaledToFit()
//                    .opacity(showLogo ? 1 : 0)
                    .offset(y: moveLogo ? -350 : 0)
//                    .animation(.easeIn(duration: 2), value: showLogo)
                    .animation(.easeInOut(duration: 1), value: moveLogo)
                VStack {
                    Spacer()
                    
                    Image("circle")
                        .padding(.bottom, -150)
                        .scaledToFit()
                        .opacity(showBrands ? 1 : 0)
                        .animation(.easeIn(duration: 1), value: showBrands)
                        .overlay {
                            
                            Image("hmLogo")
                                .position(x: 110, y: 100)
                                .opacity(showBrands ? 1 : 0)
                                .animation(.easeIn(duration: 2.5), value: showBrands)
                            
                            Image("pumaLogo")
                                .position(x: 340, y: 100)
                                .opacity(showBrands ? 1 : 0)
                                .animation(.easeIn(duration: 2.5), value: showBrands)
                            
                            Image("vanhusenLogo")
                                .position(x: 120, y: 345)
                                .opacity(showBrands ? 1 : 0)
                                .animation(.easeIn(duration: 2.5), value: showBrands)
                            
                            Image("zaraLogo")
                                .position(x: 320, y: 345)
                                .opacity(showBrands ? 1 : 0)
                                .animation(.easeIn(duration: 2.5), value: showBrands)
                            
                        }
                    
                    Spacer()
                    (
                        Text("Find Your ")
                            .foregroundColor(.white)
                        +
                        Text("Favourite")
                            .foregroundColor(.orange)
                            .fontWeight(.semibold)
                        +
                        Text(" Brand")
                            .foregroundColor(.white)
                    )
                    .opacity(showText ? 1 : 0)
                    .animation(.easeIn(duration: 1.5), value: showText)
                    .padding(.bottom, 5)
                    .foregroundColor(.white)
                    .font(.title)
                    Text("Endless fashion, effortlessly curated. Swipe, save, and shop your perfect look.")
                        .multilineTextAlignment(.center)
                        .frame(width: 300)
                        .opacity(showText ? 1 : 0)
                        .animation(.easeIn(duration: 1.5), value: showText)
                        .padding(.bottom,20)
                        .foregroundColor(Color(red: 0.561, green: 0.588, blue: 0.627))
                        .font(.system(size: 15))
                    
                    Button(action: {
                        goNext = true
                    }) {
                        Text("Swipe To Next  »")
                    }
                    .foregroundColor(.white)
                    .offset(x: showText ? 0 : -800)
                    .animation(.easeOut(duration: 1.5), value: showText)
                    .padding(.bottom, 40)
                    .font(.system(size: 20))
                }
            }
            .navigationDestination(isPresented: $goNext) {
                startpage()
            }
            
            .onAppear {
                
                showLogo = true
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    moveLogo = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {
                    showBrands = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) {
                    showText = true
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
