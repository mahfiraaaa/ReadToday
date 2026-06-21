//
//  ContentView.swift
//  ReadToday
//
//  Created by Fira on 12/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash = true
    @State private var hasCompletedOnboarding = false
    @State private var userName = ""
    @State private var books: [Book] = []
    
    var body: some View {
        if showSplash {
            SplashView(showSplash: $showSplash)
        } else if hasCompletedOnboarding {
            TabView {
                NavigationStack {
                    LibraryView(books: $books)
                }
                .tabItem {
                    Label("Library", systemImage: "book.closed.fill")
                }
                
                ProfileView(
                    books: books,
                    userName: userName
                )
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
            }
            .tint(Color("AccentColorAccessible"))
        } else {
            NameInputView(
                userName: $userName,
                hasCompletedOnboarding: $hasCompletedOnboarding
            )
        }
    }
}

#Preview {
    ContentView()
}
