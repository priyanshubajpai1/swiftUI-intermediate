//
//  BackgroundThreadBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 09/07/26.
//

//import SwiftUI
//
//@Observable class BackgroundThreadViewModel {
//    var dataArray: [String] = []
//    
//    func fetchData() {
//        
//        DispatchQueue.global(qos: .background).async {
//            let newData = self.downloadData()
//            
//            print("Check 1 \(Thread.isMainThread)")
//            print("Check 1 \(Thread.current)")
//            
//            DispatchQueue.main.async {
//                self.dataArray = newData
//                print("Check 1 \(Thread.isMainThread)")
//                print("Check 1 \(Thread.current)")
//            }
//        }
//    }
//    
//    private func downloadData() -> [String] {
//        var data: [String] = []
//        
//        for x in 0..<100 {
//            data.append("\(x)")
//            print(data)
//        }
//        return data
//    }
//}
//
//struct BackgroundThreadBootcamp: View {
//    @State var vm = BackgroundThreadViewModel()
//    
//    var body: some View {
//        ScrollView {
//            LazyVStack(spacing: 10) {
//                Text("LOAD DATA")
//                    .font(.largeTitle)
//                    .fontWeight(.semibold)
//                    .onTapGesture {
//                        vm.fetchData()
//                    }
//                
//                ForEach(vm.dataArray, id: \.self) { item in
//                    Text(item)
//                        .font(.headline)
//                        .foregroundColor(.red)
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    BackgroundThreadBootcamp()
//}


import SwiftUI

// Marking the class with @MainActor guarantees all property updates
// (like writing to dataArray) happen safely on the Main Thread.
@Observable
@MainActor
class BackgroundThreadViewModel {
    var dataArray: [String] = []
    
    // Marking a function as async lets the system know it can yield control without blocking
    func fetchData() async {
        let newData = await Task.detached(priority: .background) {
            
            return await self.downloadData()
        }.value // .value awaits the return result of the detached task
        self.dataArray = newData
        
    }
    
    private func downloadData() -> [String] {
        var data: [String] = []
        
        for x in 0..<100 {
            data.append("\(x)")
            print(data)
        }
        return data
    }
}

struct BackgroundThreadBootcamp: View {
    // Best practice: always mark state view models as private
    @State private var vm = BackgroundThreadViewModel()
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 10) {
                Text("LOAD DATA")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .onTapGesture {
                        Task {
                            await vm.fetchData()
                        }
                    }
                
                ForEach(vm.dataArray, id: \.self) { item in
                    Text(item)
                        .font(.headline)
                        .foregroundColor(.red)
                }
            }
        }
    }
}

#Preview {
    BackgroundThreadBootcamp()
}
