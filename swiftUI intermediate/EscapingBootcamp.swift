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
//        downloadData3 { [weak self] (returnedData) in
//            self?.text =  returnedData
//        }
        
        downloadData5{ [weak self] (returnedResult) in
            self?.text = returnedResult.data
        }
    }
    
    func downloadData() -> String {
        return "new Data"
    }
    
    func downloadData2(completionHandler: (_ data: String) -> ()) {
        completionHandler("New Data!!!")
    }
    
    func downloadData3(completionHandler: @escaping (_ data: String) -> ()) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            completionHandler("New Data!!!")
        }
    }
    
    func downloadData4(completionHandler: @escaping (downloadResult) -> ()) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let result = downloadResult(data: "New Data")
            completionHandler(result)
        }
    }
    
    func downloadData5(completionHandler: @escaping DownloadCompletion) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            let result = downloadResult(data: "New Data5")
            completionHandler(result)
        }
    }
}

struct downloadResult {
    let data: String
}

typealias DownloadCompletion = (downloadResult) -> ()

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
