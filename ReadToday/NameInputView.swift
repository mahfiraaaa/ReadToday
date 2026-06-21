//
//  NameInputView.swift
//  ReadToday
//
//  Created by Fira on 16/06/26.
//

import SwiftUI

struct NameInputView: View {
    @Binding var userName: String
    @Binding var hasCompletedOnboarding: Bool
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    Spacer()
                        .frame(height: 80)
                    
                    Image("inputNameLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 260)
                        .accessibilityHidden(true)
                    
                    Text("Welcome!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("PrimaryText"))
                        .padding(.top, 28)
                    
                    Text("Let's personalize your reading experience. What should we call you?")
                        .font(.body)
                        .foregroundStyle(Color("SecondaryText"))
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                        .padding(.horizontal, 32)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("YOUR NAME")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(Color("PrimaryText"))
                        
                        HStack(spacing: 14) {
                            Image(systemName: "person")
                                .font(.title3)
                                .foregroundStyle(Color("SecondaryText"))
                                .accessibilityHidden(true)
                            
                            TextField("Enter Your Name", text: $userName)
                                .font(.body)
                                .foregroundStyle(Color("PrimaryText"))
                                .accessibilityLabel("Your name")
                        }
                        .padding(.horizontal, 18)
                        .frame(minHeight: 52)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color("CardBorder"), lineWidth: 1)
                        }
                    }
                    .padding(.horizontal, 32)
                    .padding(.top, 28)
                    
                    Button {
                        hasCompletedOnboarding = true
                    } label: {
                        Text("Continue")
                            .font(.headline)
                            .foregroundStyle(Color("ButtonText"))
                            .frame(maxWidth: .infinity)
                            .frame(minHeight: 52)
                            .background(Color("ButtonBackground"))
                            .clipShape(Capsule())
                    }
                    .padding(.horizontal, 32)
                    .padding(.top, 20)
                    
                    Spacer()
                        .frame(height: 80)
                }
            }
        }
    }
}

#Preview {
    NameInputView(
        userName: .constant(""),
        hasCompletedOnboarding: .constant(false)
    )
}
