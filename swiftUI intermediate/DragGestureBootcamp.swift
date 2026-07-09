//
//  DragGestureBootcamp.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 02/07/26.
//

import SwiftUI

struct DragGestureBootcamp: View {
    
    @State var offset: CGSize = .zero
    
    var body: some View {
        // 1. Wrap the content in a GeometryReader
        GeometryReader { geometry in
            ZStack {
                VStack {
                    Text("\(offset.width)")
                    Spacer()
                }
                
                RoundedRectangle(cornerRadius: 20)
                    .frame(width: 300, height: 500)
                    .offset(offset)
                    // 2. Pass the width from geometry into your functions
                    .scaleEffect(getScaleAmount(viewWidth: geometry.size.width))
                    .rotationEffect(Angle(degrees: getRotationAmount(viewWidth: geometry.size.width)))
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                withAnimation(.spring()) {
                                    offset = value.translation
                                }
                            }
                            .onEnded { _ in
                                withAnimation(.spring()) {
                                    offset = .zero
                                }
                            }
                    )
            }
            // 👇 ADD THIS LINE HERE to force the ZStack to center itself in the screen
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
    
    // 3. Updated functions to accept the width parameter
    func getScaleAmount(viewWidth: CGFloat) -> CGFloat {
        let max = viewWidth / 2
        let currentAmount = abs(offset.width)
        let percentage = currentAmount / max
        return 1.0 - min(percentage, 0.5) * 0.5
    }
    
    func getRotationAmount(viewWidth: CGFloat) -> Double {
        let max = viewWidth / 2
        let currentAmount = offset.width
        let percentage = currentAmount / max
        let percentageAsDouble = Double(percentage)
        let maxAngle: Double = 10
        return percentageAsDouble * maxAngle
    }
}
#Preview {
    DragGestureBootcamp()
}
