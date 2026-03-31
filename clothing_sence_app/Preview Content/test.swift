//
//  test.swift
//  clothing_sence_app
//
//  Created by CDMI on 11/03/26.
//

import SwiftUI

struct test: View {
    
    @State private var notification = false
    @State private var searchText = ""
    
    let categories = ["ALL","MEN","WOMEN","KIDS","WEATHER"]
    
    @State private var selectedTab = 0
    
    var body: some View {
        
        NavigationStack {
            
            ZStack(alignment: .bottom) {
                
                Image("background")
                    .resizable()
                    .ignoresSafeArea()
                
                ScrollView {
                    
                    VStack {
                        
                        // Header
                        HStack {
                            
                            Button(action: {}) {
                                Image("homeproFileFream")
                            }
                            
                            VStack(spacing:4) {
                                
                                (
                                    Text("Hello ")
                                        .foregroundColor(.white)
                                    +
                                    Text("Name 👋")
                                        .foregroundColor(.orange)
                                )
                                
                                HStack {
                                    Text("Country")
                                        .foregroundColor(.white)
                                    
                                    Image("location")
                                        .resizable()
                                        .frame(width:20,height:20)
                                }
                            }
                            
                            Spacer()
                            
                            Button(action:{}) {
                                Image("stor")
                            }
                            
                            Button(action:{
                                notification.toggle()
                            }) {
                                Image(notification ? "notificationon" : "notification")
                            }
                        }
                        .padding(.horizontal)
                        
                        
                        // Search
                        Image("searchBox")
                            .resizable()
                            .frame(height:60)
                            .overlay(
                                HStack {
                                    
                                    TextField("Search ...", text: $searchText)
                                        .font(.system(size:20))
                                        .foregroundColor(.white)
                                        .padding(.leading,60)
                                    
                                    if !searchText.isEmpty {
                                        Button {
                                            searchText = ""
                                        } label: {
                                            Image(systemName:"x.circle.fill")
                                                .foregroundColor(.orange)
                                        }
                                        .padding(.trailing)
                                    }
                                }
                            )
                            .padding()
                        
                        
                        // Banner
                        Image("banner")
                            .overlay(
                                Button(action:{}) {
                                    Image("shopNowButton")
                                }
                                .padding(),
                                alignment: .bottomLeading
                            )
                        
                        
                        // Categories
                        ScrollView(.horizontal, showsIndicators:false) {
                            
                            HStack(spacing:15) {
                                
                                ForEach(categories, id:\.self) { item in
                                    
                                    Button(action:{}) {
                                        
                                        Text(item)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal,25)
                                            .padding(.vertical,12)
                                            .background(Color.gray.opacity(0.2))
                                            .clipShape(Capsule())
                                    }
                                }
                            }
                            .padding()
                        }
                        
                        
                        products("All","Products")
                        
                        
                        // Example product cards
                        HStack(spacing:20) {
                            
                            productCard("clothsemple1","Mexi Dress","Women Clothing","7,999")
                            productCard("clothsemple2","Men's Formal B.","Men Clothing","10,880")
                        }
                        .padding()
                        
                        
                        products("New","Products")
                        
                        
                        Image("banner1")
                        
                        
                        products("Most","Popular")
                        
                        
                        ScrollView(.horizontal, showsIndicators:false) {
                            
                            HStack(spacing:15) {
                                
                                smallbanner("SmallBanner1","SmallBanner1photo","7,999")
                                smallbanner("SmallBanner2","SmallBanner2photo","10,880")
                                smallbanner("SmallBanner3","SmallBanner3photo","2,399")
                                smallbanner("SmallBanner4","SmallBanner4photo","1,599")
                            }
                            .padding(.bottom,100)
                        }
                    }
                }
                
                
                // Bottom Tab Bar
                Image("toolbar")
                    .overlay(
                        HStack {
                            
                            tabItem(icon:"house.fill",title:"Home",index:0)
                            
                            Spacer()
                            
                            tabItem(icon:"bag",title:"Cart",index:1)
                            
                            Spacer()
                            
                            tabItem(icon:"heart",title:"Like",index:2)
                            
                            Spacer()
                            
                            tabItem(icon:"person.circle",title:"Profile",index:3)
                        }
                        .padding(.horizontal,30)
                        .padding(.vertical,12)
                    )
            }
            .navigationBarBackButtonHidden()
        }
    }
    
    
    // Section title
    func products(_ first:String,_ second:String) -> some View {
        
        HStack {
            
            (
                Text(first)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .font(.system(size:30))
                +
                Text(" \(second)")
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
                    .font(.system(size:30))
            )
            
            Spacer()
            
            Text("See All")
                .foregroundColor(.white)
            
            Button(action:{}) {
                Image("goNext")
            }
        }
        .padding()
    }
    
    
    // Product Card
    func productCard(_ image:String,_ name:String,_ category:String,_ price:String) -> some View {
        
        VStack(alignment:.leading) {
            
            Image(image)
                .resizable()
                .scaledToFit()
            
            Text(name)
                .foregroundColor(.white)
                .fontWeight(.bold)
            
            Text(category)
                .foregroundColor(.gray)
                .font(.system(size:12))
            
            Text("₹\(price)")
                .foregroundColor(.orange)
        }
        .frame(width:160)
    }
    
    
    // Small Banner
    func smallbanner(_ bg:String,_ img:String,_ price:String) -> some View {
        
        Image(bg)
            .overlay(
                VStack {
                    
                    Image(img)
                    
                    Spacer()
                    
                    Text("₹\(price)")
                        .foregroundColor(.orange)
                }
                .padding()
            )
    }
    
    
    // Tab Item
    func tabItem(icon:String,title:String,index:Int) -> some View {
        
        Button {
            selectedTab = index
        } label: {
            
            VStack(spacing:4) {
                
                Image(systemName:icon)
                    .foregroundColor(selectedTab == index ? .orange : .white)
                
                Text(title)
                    .font(.system(size:12))
                    .foregroundColor(selectedTab == index ? .orange : .white)
            }
        }
    }
}

#Preview {
    test()
}
