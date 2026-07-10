//
//  EscapingBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 09/07/26.
//

import SwiftUI

@Observable class EscapingViewModel {
    
    var text: String = "Hiii"
    
    func getData() {
        let newData = downloadData()
        text = newData
    }
    
    func downloadData() -> String {
        return "new Data"
    }
    
//    func downloadData2() {
//        return "New Data!!!"
//    }
    func downloadData2() -> String {
        return "new Data"
    }
    
}

struct EscapingBootcamp: View {
    @State private var vm = EscapingViewModel()
    
    var body: some View {
        Text(vm.text)
            .font(.largeTitle)
            .fontWeight(.semibold)
            .foregroundStyle(.blue)
            .onTapGesture {
                vm.getData()
            }
    }
}

#Preview {
    EscapingBootcamp()
}
