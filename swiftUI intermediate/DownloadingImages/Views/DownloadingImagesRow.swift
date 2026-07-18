//
//  DownloadingImagesRow.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 16/07/26.
//

import SwiftUI

struct DownloadingImagesRow: View {
    let model: PhotoModel
    
    var body: some View {
        HStack {
            DownloadingImageView(url: model.url, key: "\(model.id)")
                .frame(width: 75, height: 75)
            VStack(alignment: .leading) {
                Text(model.title)
                    .font(.headline)
                Text(model.url)
                    .foregroundStyle(.gray)
                    .italic()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    DownloadingImagesRow(model: PhotoModel(albumId: 1, id: 1, title: "hi", url: "https://picsum.photos/id/237/200/200", thumbnailUrl: "https://picsum.photos/id/237/200/200"))
}
