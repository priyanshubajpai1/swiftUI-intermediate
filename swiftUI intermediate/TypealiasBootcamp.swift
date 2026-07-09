//
//  TypealiasBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 09/07/26.
//

import SwiftUI

struct MovieModel {
    let title: String
    let director: String
    let count: Int
}

typealias TVModel = MovieModel

struct TypealiasBootcamp: View {
    
//    @State var item: MovieModel = MovieModel(title: "Title", director: "John", count: 5)
    @State var item: TVModel = TVModel(title: "TV title", director: "Chris", count: 4)
    
    var body: some View {
        VStack {
            Text(item.title)
            Text(item.director)
            Text("\(item.count)")
        }
    }
}

#Preview {
    TypealiasBootcamp()
}
