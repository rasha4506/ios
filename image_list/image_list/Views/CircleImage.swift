//
//  CircleImage.swift
//  image_list
//
//  Created by ddukk17 on 11.08.25.
//

import SwiftUI


struct CircleImage: View {
    var image: Image


    var body: some View {
        image
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.red, lineWidth: 4)
            }
            .shadow(radius: 7)
    }
}

struct CircleImage_Previews:
    PreviewProvider{
    static var previews:some View{
        CircleImage(image: Image("Icy Bay"))
    }
}
