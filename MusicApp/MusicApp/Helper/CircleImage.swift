//
//  CircleImage.swift
//

import SwiftUI

struct CircleImage: View{
    
    var image: Image
    
    var body: some View {
        Image("DanielPic")
            .resizable()
            .frame(width: 250, height: 250, alignment: .center)
            .scaledToFit()
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.black, lineWidth: 4)
                .shadow(radius: 7)
           }

    }
}

#Preview {
    CircleImage(image: Image("DanielPic"))}
