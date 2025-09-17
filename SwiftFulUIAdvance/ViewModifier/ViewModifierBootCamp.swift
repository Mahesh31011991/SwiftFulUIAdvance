//
//  ViewModifierBootCamp.swift
//  SwiftFulUIAdvance
//
//  Created by Mahesh Behere on 17/09/25.
//

import SwiftUI


struct DefaultButtonModifier: ViewModifier{
    let backgroundColor:Color
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.white)
            .frame(height: 70)
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .cornerRadius(15)
            .shadow(radius: 20)
           
    }
}

extension View{
    func defaultButtonStyle(backgroundColor: Color = .blue) -> some View{
        self.modifier(DefaultButtonModifier(backgroundColor: backgroundColor))
    }
}

struct ViewModifierBootCamp: View {
    
    var body: some View {
        VStack(spacing: 20){
            Text("Hello World")
                .defaultButtonStyle(backgroundColor: .orange)
            Text("Hello Everyone")
                .defaultButtonStyle()
            Text("Hello Modifier")
                .defaultButtonStyle(backgroundColor: .brown)
        }
        .padding()
    }
}

#Preview {
    ViewModifierBootCamp()
}
