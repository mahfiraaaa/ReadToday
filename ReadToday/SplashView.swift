//
//  SplashView.swift
//  ReadToday
//
//  Created by Fira on 17/06/26.
//

import SwiftUI

struct SplashView: View {
    @Binding var showSplash: Bool
    
    var body: some View {
        ZStack {
            Color(red: 0.96, green: 0.95, blue: 0.95)
                .ignoresSafeArea()
            
            Image("splashLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 260)
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                showSplash = false
            }
        }
    }
}

#Preview {
    SplashView(showSplash: .constant(true))
}
