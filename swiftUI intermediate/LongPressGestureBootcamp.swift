//
//  LongPressGestureBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 02/07/26.
//


import SwiftUI

struct LongPressGestureBootcamp: View {
    
    @State var isComplete: Bool = false
    @State var isSuccess: Bool = false
    
    var body: some View {
        VStack(spacing: 30) {
            // Progress Bar
            Rectangle()
                .fill(isSuccess ? Color.green : Color.blue)
                .frame(maxWidth: isComplete ? .infinity : 0)
                .frame(height: 55)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.3))
            
            HStack(spacing: 20) {
                // Click Here Button
                Text("Click here")
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(Color.black)
                    .cornerRadius(10)
                    .onLongPressGesture(minimumDuration: 1.0, maximumDistance: 50) {
                        // This block triggers ONLY when the full 1.0 second is reached successfully
                        withAnimation(.easeInOut) {
                            isSuccess = true
                        }
                    } onPressingChanged: { (isPressing) in
                        // This triggers dynamically as your finger presses down or lifts up
                        if isPressing {
                            // User started pressing -> animate bar towards full
                           withAnimation(.easeInOut(duration: 1.0)) {
                                isComplete = true
                            }
                        } else {
                            // User let go -> only reset if they failed to reach 1.0 second
                            if !isSuccess {
                                withAnimation(.easeInOut) {
                                    isComplete = false
                                }
                            }
                        }
                    }
                

                // Reset Button
                Text("Reset")
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(Color.black)
                    .cornerRadius(10)
                    .onTapGesture {
                        withAnimation(.easeInOut) {
                            isComplete = false
                            isSuccess = false
                        }
                    }
            }
        }
    }
}

#Preview {
    LongPressGestureBootcamp()
}
