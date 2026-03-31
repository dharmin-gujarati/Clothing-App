//
//  HomePage.swift
//  clothing_sence_app
//
//  Created by CDMI on 07/03/26.
//

import SwiftUI

struct HomePage: View {
    @State private var notification = false
    @State private var searchText = ""
    let categories = ["ALL","MEN","WOMEN","KIDS","WEATHER"]
    @State private var rating = 3
    @State private var selectedTab = 0
    @State var shopping = false
    var body: some View {
        NavigationStack{
            ZStack(alignment: .bottom){
                Image("background")
                    .resizable()
                    .ignoresSafeArea()
                ScrollView{
                    VStack{
                        
                        HStack{
                            Button(action:{
                                
                            }){
                                Image("homeproFileFream")
                                    .overlay{
                                        Rectangle()
                                            .fill(.black)
                                            .padding(.all, 1.0)
                                        
                                            .cornerRadius(15)
                                    }
                            }
                            VStack(spacing:4){
                                (
                                    Text("Hello ")
                                        .foregroundColor(.white)
                                        .font(.system(size: 15))
                                    +
                                    Text("Name 👋")
                                        .foregroundColor(.orange)
                                        .font(.system(size: 15))
                                )
                                HStack(alignment: .center){
                                    Text("contry")
                                        .foregroundColor(.white)
                                    Image("location")
                                        .resizable()
                                        .frame(width: 20, height: 20)
                                        .offset(y: 5)
                                }
                            }
                            Spacer()
                            Button(action:{
                                
                            }){
                                Image("stor")
                            }
                            
                            if notification{
                                Button(action:{
                                    notification = false
                                }){
                                    Image("notificationon")
                                }
                                
                            }else{
                                Button(action:{
                                    notification = true
                                }){
                                    Image("notification")
                                }
                            }
                        }
                        .padding(.horizontal, 10)
                        HStack {
                            Image("searchBox")
                                .resizable()
                                .frame(width: 400 ,height: 61)
                            
                                .overlay{
                                    HStack{
                                        TextField("Search ...", text: $searchText)
                                            .bold()
                                            .font(.system(size: 25))
                                            .foregroundColor(.white)
                                            .padding(.leading, 70)
                                        if !searchText.isEmpty {
                                            Button(action:{
                                                searchText = ""
                                            }){
                                                Image(systemName:"x.circle.fill")
                                                    .resizable()
                                                    .frame(width: 30 , height: 30)
                                                    .padding()
                                                    .foregroundColor(.orange)
                                            }
                                        }
                                    }
                                    
                                }
                            
                            
                        }
                        .padding()
                        Image("banner")
                            .overlay{
                                Button(action:{
                                    
                                }){
                                    Image("shopNowButton")
                                }
                                .position(x:60 , y: 165)
                            }
                        ScrollView(.horizontal, showsIndicators: false) {
                            
                            HStack(spacing: 15) {
                                
                                ForEach(categories, id: \.self) { item in
                                    
                                    Button(action: {
                                        
                                    }) {
                                        Text(item)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 25)
                                            .padding(.vertical, 12)
                                            .background(Color.gray.opacity(0.2))
                                            .clipShape(Capsule())
                                    }
                                }
                            }
                            .padding()
                        }
                        products("All ","products")
                        HStack(spacing:20){
                            structfile(shopping: $shopping, clothsemple: "clothsemple1", name: "Mexi Dress", clothing: "Women Clothing", price: "7,999")
                            structfile(shopping: $shopping, clothsemple: "clothsemple2", name: "Men's Formal B.", clothing: "Men Clothing", price: "10,880")
                        }
                        .padding()
                        products("New ", "products")
                        Image("banner1")
                            .overlay{
                                VStack{
                                    HStack{
                                        (
                                            Text("30%")
                                                .bold()
                                                .font(.system(size: 20))
                                                .foregroundColor(.orange)
                                            +
                                            Text("OFF")
                                                .font(.system(size: 15))
                                                .foregroundColor(.orange)
                                        )
                                        .frame(width: 50)
                                        .multilineTextAlignment(.center)
                                        Spacer()
                                        (
                                            Text("BUY 1 \n")
                                                .bold()
                                                .font(.system(size: 20))
                                                .foregroundColor(.orange)
                                            +
                                            Text("GET 1 FREE")
                                                .font(.system(size: 15))
                                                .foregroundColor(.orange)
                                        )
                                        .frame(width: 90)
                                        .multilineTextAlignment(.center)
                                    }
                                    Spacer()
                                }
                                .padding()
                                
                            }
                        products("Most ", "Popular")
                            .padding(.top,-70)
                        ScrollView(.horizontal, showsIndicators: false) {
                            
                            HStack(spacing: 15) {
                                smallbanner("SmallBanner1", "SmallBanner1photo","7,999")
                                smallbanner("SmallBanner2", "SmallBanner2photo","10,880")
                                smallbanner("SmallBanner3", "SmallBanner3photo","2,399")
                                smallbanner("SmallBanner4", "SmallBanner4photo","1,599")
                            }
                            .padding(.bottom , 100)
                        }
                    }
                }
                Image("toolbar")
                    .overlay{
                        HStack {
                            
                            tabItem(icon: "house.fill", title: "Home", index: 0)
                            Spacer()
                            
                            tabItem(icon: "bag", title: "Cart", index: 1)
                            Spacer()
                            
                            tabItem(icon: "heart", title: "Like", index: 2)
                            Spacer()
                            
                            tabItem(icon: "person.circle", title: "Profile", index: 3)
                        }
                        .padding(.horizontal, 30)
                        .padding(.vertical, 12)
                    }
                    .offset(y:30)
            }
            .navigationDestination(isPresented: $shopping) {
                shoppingpage()
            }
            .navigationBarBackButtonHidden()
        }
    }
    func products(_ i : String,_ j : String)-> some View{
        HStack(spacing : 10){
            (
                Text(i)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .font(.system(size: 30))
                +
                Text(j)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
                    .font(.system(size: 30))
            )
            Spacer()
            Text("See All")
                .foregroundColor(.white)
                .font(.system(size: 15))
            Button(action:{
                
            }){
                Image("goNext")
            }
        }
        .padding()
    }
    func smallbanner(_ i : String,_ j : String,_ price : String)-> some View {
        Image(i)
            .overlay{
                VStack{
                    Image(j)
                        .scaledToFill()
                    Spacer()
                    Text(price)
                }
                .padding(.bottom)
                .padding(.top , 20)
                .foregroundColor(.orange)
                
            }
    }
    func tabItem(icon: String, title: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 4) {
                
                Image(systemName: icon)
                    .foregroundColor(selectedTab == index ? .orange : .white)
                
                Text(title)
                    .font(.system(size: 12))
                    .foregroundColor(selectedTab == index ? .orange : .white)
            }
        }
    }
}

#Preview {
    HomePage()
}
