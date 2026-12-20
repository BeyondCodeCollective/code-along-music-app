//
//  CategoryHome.swift

//

import SwiftUI

struct CategoryHome: View {
    @Environment(ModelData.self) var modelData
    
    
    var body: some View {
        NavigationSplitView {
            List {
                modelData.features[0].album
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .clipped()
                    .listRowInsets(EdgeInsets())
                
                
                ForEach(modelData.categories.keys.sorted(), id: \.self) { key in
                    CategoryRow(categoryName:key, items: modelData.categories[key]!)
                }
                .listRowInsets(EdgeInsets())
            }
                .navigationTitle("Featured")
        } detail: {
            Text("Select a Playlist")
        }
    }
}

#Preview {
    CategoryHome()
        .environment(ModelData())
}
