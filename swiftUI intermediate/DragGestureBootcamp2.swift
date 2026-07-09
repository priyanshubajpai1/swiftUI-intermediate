//
//  DragGestureBootcamp2.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 04/07/26.
//

import SwiftUI

struct DragGestureBootcamp2: View {
    
    // 1. Initialize to 0 or a sensible default
    @State var startingOffsetY: CGFloat = 0
    @State var currentDragOffsetY: CGFloat = 0
    @State var endingOffsetY: CGFloat = 0
    
    var body: some View {
        // 2. Wrap everything inside a GeometryReader to get the container height safely
        GeometryReader { geometry in
            ZStack {
                Color.green.ignoresSafeArea()
                
                MySignUpView()
                    .offset(y: startingOffsetY)
                    .offset(y: currentDragOffsetY)
                    .offset(y: endingOffsetY)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                withAnimation(.spring()) {
                                    currentDragOffsetY = value.translation.height
                                }
                            }
                            .onEnded { value in
                                withAnimation(.spring()) {
                                    if currentDragOffsetY < -150 {
                                        endingOffsetY = -startingOffsetY
                                    } else if endingOffsetY != 0 && currentDragOffsetY > 150 {
                                        endingOffsetY = 0
                                    }
                                    currentDragOffsetY = 0
                                }
                            }
                    )
            }
            Text("\(currentDragOffsetY)")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            // 3. Set the math cleanly here when the view loads!
            .onAppear {
                startingOffsetY = geometry.size.height * 0.85
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    DragGestureBootcamp2()
}


struct MySignUpView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "chevron.up")
                .padding(.top)
            Text("Sign up")
                .font(.headline)
                .fontWeight(.semibold)
            
            Image(systemName: "flame.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
            
            Text("This is the decription for our app. This is my favorite SwiftUI course and I recommend to all of my friends to subscribe to Swiftful Thinking!")
                .multilineTextAlignment(.center)
            
            Text("CREATE AN ACCOUNT")
                .foregroundColor(.white)
                .font(.headline)
                .padding()
                .padding(.horizontal)
                .background(Color.black.cornerRadius(10))
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(30)
    }
}
