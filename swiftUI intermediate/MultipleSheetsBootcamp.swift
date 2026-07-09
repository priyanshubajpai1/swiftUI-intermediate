//
//  MultipleSheetsBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 03/07/26.
//

import SwiftUI

struct RandomModel: Identifiable {
    let id = UUID().uuidString
    let title: String
}


// 1 - use a binding
// 2 - use multiple .sheets
// 3 - use $item


struct MultipleSheetsBootcamp: View {
    @State var selectedModel: RandomModel? = nil
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                ForEach(0..<50) { index in
                    Button("Button \(index)") {
                        selectedModel = RandomModel(title: "\(index)")
                    }
                }
            }
            .sheet(item: $selectedModel) { model in
                NextScreen(selectedModel: model)
            }
        }
    }
}


struct NextScreen: View {
    
    let selectedModel: RandomModel
    
    var body: some View {
        Text(selectedModel.title)
            .font(.largeTitle)
    }
}


#Preview {
    MultipleSheetsBootcamp()
}
