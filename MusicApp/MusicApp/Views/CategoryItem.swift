//
//  CategoryItem.swift
//

import SwiftUI

struct CategoryItem: View {
    var playlist: PlaylistSt
    
    var body: some View {
        VStack(alignment: .leading) {
            playlist.album
                .renderingMode(.original)
                .resizable()
                .frame(width: 155, height: 155)
                .cornerRadius(5)
            Text(playlist.name)
                .foregroundStyle(.primary)
                .font(.caption)
        }
        .padding(.leading, 15)
    }
}

#Preview {
    CategoryItem(playlist: ModelData().playlists[0])
}
