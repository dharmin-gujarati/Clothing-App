//
//   RattingView.swift
//  clothing_sence_app
//
//  Created by CDMI on 10/03/26.
//

import SwiftUI

struct RatingView: View {
    @Binding var rating: Int
    let maxRating: Int = 5
    
    var body: some View {
        HStack(spacing: 0.15){
            ForEach(1...maxRating, id: \.self) { number in
                Image(systemName: number <= rating ? "star.fill" : "star")
                    .resizable()
                    .foregroundColor(.yellow)
                    
                    .frame(width: 8 , height: 8)
                    .onTapGesture {
                        rating = number
                    }
                    
            }
        }
    }
}
