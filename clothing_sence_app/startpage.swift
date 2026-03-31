//
//  startpage.swift
//  clothing_sence_app
//
//  Created by CDMI on 06/03/26.
//



import SwiftUI

struct startpage: View {
    
    @State private var offset1: CGFloat = 0
    @State private var offset: CGFloat = 0
    
    let buttonWidth: CGFloat = 300
    let circleWidth: CGFloat = 110
    
    @State private var goHome = false
    
    let columns = [
        GridItem(.flexible(), spacing: 5),
        GridItem(.flexible(), spacing: 5),
        GridItem(.flexible(), spacing: 5)
    ]
    
    let images = [
        "model1","model2","model3",
        "model9","model8","model6",
        "model7","model5","model4"
    ]
    
    let timer = Timer.publish(every: 0.02, on: .main, in: .common).autoconnect()
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Rectangle()
                    .ignoresSafeArea()
                
                GeometryReader { geo in
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        
                        LazyVGrid(columns: columns, spacing: 5) {
                            
                            ForEach(0..<images.count * 12, id: \.self) { i in
                                
                                Image(images[i % images.count])
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: gridHeight(i))
                                    .clipped()
                                    .cornerRadius(20)
                            }
                        }
                        .padding(5)
                        .offset(y: offset)
                        .onReceive(timer) { _ in
                            
                            offset -= 0.5
                            if abs(offset) > geo.size.height {
                                offset = 0
                            }
                        }
                    }
                }
                
                Image("sheding")
                    .ignoresSafeArea()
                
                VStack {
                    
                    Image("logo")
                        .padding(.top, 40)
                    
                    Spacer()
                    
                    Image("sheetbox")
                        .padding(.bottom, 5)
                        .ignoresSafeArea()
                    
                        .overlay {
                            
                            VStack {
                                
                                (
                                    Text("Where fashion meets ")
                                        .foregroundColor(.white)
                                    +
                                    Text("\nGlamour Hive")
                                        .foregroundColor(.orange)
                                        .fontWeight(.semibold)
                                    +
                                    Text(" FashIon Style")
                                        .foregroundColor(.white)
                                )
                                .multilineTextAlignment(.center)
                                .padding(.bottom, 10)
                                .frame(width: 400)
                                .font(.title)
                                
                                Text("Find your next favourite look in seconds. Because style should never be a struggle.")
                                    .multilineTextAlignment(.center)
                                    .frame(width: 350)
                                    .padding(.bottom,20)
                                    .foregroundColor(Color(red: 0.561, green: 0.588, blue: 0.627))
                                    .font(.system(size: 15))
                                
                                Capsule()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.brown.opacity(0.4),Color.black.opacity(0.7)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(width: buttonWidth, height: 60)
                                    .overlay {
                                        
                                        HStack {
                                            Spacer()
                                            Image(systemName: "chevron.right")
                                                .foregroundColor(.gray)
                                                .padding()
                                        }
                                        
                                        HStack {
                                            
                                            ZStack {
                                                Capsule()
                                                    .fill(Color.white)
                                                
                                                Text("Get Started")
                                                    .foregroundColor(.black)
                                                    .font(.headline)
                                            }
                                            .frame(width: circleWidth, height: 50)
                                            .offset(x: offset1)
                                            .gesture(
                                                DragGesture()
                                                    .onChanged { value in
                                                        if value.translation.width > 0 &&
                                                            value.translation.width < buttonWidth - circleWidth {
                                                            offset1 = value.translation.width
                                                        }
                                                    }
                                                    .onEnded { _ in
                                                        
                                                        if offset1 > buttonWidth * 0.5 {
                                                            offset1 = buttonWidth - circleWidth
                                                            goHome = true
                                                        } else {
                                                            offset1 = 0
                                                        }
                                                    }
                                            )
                                            
                                            Spacer()
                                        }
                                        
                                        .frame(width: buttonWidth - 10)
                                    }
                                    .padding(.bottom , 30)
                                    .navigationDestination(isPresented: $goHome) {
                                        loginpage()
                                    }
                            }
                        }
                }
            }
            .navigationBarBackButtonHidden()
        }
    }
    
    
    func gridHeight(_ index: Int) -> CGFloat {
        
        let pattern: [CGFloat] = [
            220,300,220,
            300,220,300,
            220,300,220
        ]
        
        return pattern[index % pattern.count]
    }
}

#Preview {
    startpage()
}
