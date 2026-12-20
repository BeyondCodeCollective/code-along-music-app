//
//  CategoryRow.swift
//

import SwiftUI

struct CategoryRow: View {
   // var playlist: PlaylistStruct
    
    var categoryName: String
    var items: [PlaylistSt]
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text(categoryName)
                .font(.headline)
                .padding(.leading, 15)
                .padding(.top, 5)
            
            ScrollView(.horizontal, showsIndicators: false){
                HStack(alignment: .top, spacing: 0){
                    ForEach(items) {playlist in
                        NavigationLink{
                            PlaylistDetail(playlist: playlist)
                        } label: {
                            CategoryItem(playlist: playlist)
                        }
                    }
                }
            }
            .frame(height: 185)
    }
    }
}

#Preview {
    let playlists = ModelData().playlists
    CategoryRow(
        categoryName: playlists[0].mood.rawValue,
        items: Array(playlists.prefix(4))
        )
}
