//
//  LandmarkList.swift
//  image_list
//
//  Created by ddukk17 on 11.08.25.
//

import SwiftUI


struct LandmarkList: View {
    var body: some View {
        NavigationView{
            List(landmarks) { landmark in
                NavigationLink {
                    LandmarkDetail(landmark: landmark)
                } label: {
                    LandmarkRow(landmark: landmark)
                }
            }
            .navigationTitle("Landmarks")
            .listStyle(.plain)
        }
    }
}
struct LandmarList_Previews:
    PreviewProvider{
    static var previews:some View{
        LandmarkList()
    }
}

