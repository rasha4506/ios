//
//  LandmarkRow.swift
//  image_list
//
//  Created by ddukk17 on 11.08.25.
//

import SwiftUI


struct LandmarkRow: View {
    var landmark: Landmark


    var body: some View {
        HStack {
            landmark.image
                .resizable()
                .frame(width: 60, height: 60)
            Text(landmark.name)


            Spacer()
        }
    }
}


struct LandmarkRow_Previews:
    PreviewProvider{
    static var previews:some View{
        Group{
            LandmarkRow(landmark: landmarks[2])
                   LandmarkRow(landmark: landmarks[1])
        }
    }
}
