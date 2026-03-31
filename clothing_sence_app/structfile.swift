//
//  structfile.swift
//  clothing_sence_app
//
//  Created by CDMI on 06/03/26.
//

import SwiftUI

struct structfile: View {
    @Binding var shopping: Bool
       @State private var rating = 3
       var clothsemple : String
       var name : String
       var clothing : String
       var price : String
    
    
    var body: some View {
        Image("shopingBakgrount")
        .overlay{
            VStack{
                Image(clothsemple)
                
                HStack{
                    Button(action:{
                        shopping = true
                    }){
                        Image("shoppingButton")
                    }
                    Button(action:{
                    }){
                        Image("likeButton")
                    }
                }
                .position(x:124 , y:-30)
                Spacer()
                HStack{
                    VStack(alignment: .leading){
                        Spacer()
                        Text(name)
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                        Spacer()
                        Text(clothing)
                            .foregroundColor(.gray)
                            .font(.system(size: 15))
                        Spacer()
                        HStack{
                            Text(price)
                                .bold()
                                .foregroundColor(.orange)
                                .font(.system(size: 20))
//                                                Spacer()
//                                                Image("shopingBakgrount2")
                        }
                        
                    }
                    .position(x:65 , y:-20)
                    VStack(spacing:20){
                        RatingView(rating: $rating)
                        Image("shopingBakgrount2")
                    }
                    .position(x:15,y:0)
                    .frame(width: 50)
                }
            }
            
    }
    }
}
#Preview {
    structfile(shopping: .constant(false) , clothsemple: "clothsemple1" , name: "Maxi Dress" , clothing: "Women Clothing",price: "₹ 7,999")
}
