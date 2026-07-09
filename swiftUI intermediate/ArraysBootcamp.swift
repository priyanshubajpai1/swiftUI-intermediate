//
//  ArraysBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 07/07/26.
//

import SwiftUI

struct UserModel: Identifiable {
    let id = UUID().uuidString
    let name: String?
    let points: Int
    let isVerified: Bool
}

@Observable class ArrayModificationViewModel {
    
    var dataArray: [UserModel] = []
    var filteredArray: [UserModel] = []
    var mappedArray: [String] = []
    
    init() {
        getUsers()
        updateFilteredArray()
    }
    
    func updateFilteredArray() {
        // sort
        // filter
        // map
        
        
        // sort
//        filteredArray = dataArray.sorted { user1, user2 in
//            return user1.points < user2.points
//        }
        
//        filteredArray = dataArray.sorted(by: {$0.points < $1.points})
        
        //filter
//        filteredArray = dataArray.filter({ user in
//            return user.points > 20
//        })
        
//        filteredArray = dataArray.filter({ !$0.isVerified })
        
        // map
//        mappedArray = dataArray.map({ user in
//            return user.name
//        })
        
//        mappedArray = dataArray.map({$0.name})
        
//        mappedArray = dataArray.compactMap({ user in
//            return user.name
//        })
        
//        let sort = dataArray.sorted(by: {$0.points > $1.points})
//        let filter = dataArray.filter({$0.isVerified})
//        let map = dataArray.compactMap({$0.name})
        
        mappedArray = dataArray
            .sorted(by: {$0.points > $1.points})
            .filter({$0.isVerified})
            .compactMap({$0.name})
    }
    
    func getUsers() {
        let user1 = UserModel(name: "John", points: 5, isVerified: true)
        let user2 = UserModel(name: "Nick", points: 15, isVerified: false)
        let user3 = UserModel(name: nil, points: 50, isVerified: true)
        let user4 = UserModel(name: "Chris", points: 10, isVerified: true)
        let user5 = UserModel(name: "Tom", points: 6, isVerified: false)
        let user6 = UserModel(name: "Rdj", points: 20, isVerified: true)
        let user7 = UserModel(name: "Cap", points: 0, isVerified: true)
        let user8 = UserModel(name: nil, points: 45, isVerified: false)
        let user9 = UserModel(name: "Thor", points: 30, isVerified: true)
        let user10 = UserModel(name: "Emily", points: 25, isVerified: false)
        self.dataArray.append(contentsOf: [
            user1,
            user2,
            user3,
            user4,
            user5,
            user6,
            user7,
            user8,
            user9,
            user10,
        ])
    }
    
}

struct ArraysBootcamp: View {
    
    @State private var vm = ArrayModificationViewModel()
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 10) {
                ForEach(vm.mappedArray, id: \.self) { name in
                    Text(name)
                        .font(.title)
                }
                
//                ForEach(vm.filteredArray) { user in
//                    VStack(alignment: .leading) {
//                        Text(user.name)
//                        HStack {
//                            Text("Points: \(user.points)")
//                            Spacer()
//                            if user.isVerified {
//                                Image(systemName: "flame.fill")
//                            }
//                        }
//                    }
//                    .foregroundStyle(.white)
//                    .padding()
//                    .background(Color.blue.cornerRadius(10))
//                    .padding(.horizontal)
//                }
            }
        }
    }
}

#Preview {
    ArraysBootcamp()
}
