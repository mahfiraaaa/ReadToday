//
//  ProfileView.swift
//  ReadToday
//
//  Created by Fira on 15/06/26.
//

import SwiftUI

struct ProfileView: View {
    let books: [Book]
    let userName: String
    
    var finishedBooks: Int {
        books.filter { $0.currentPage == $0.totalPage }.count
    }
    
    var currentlyReading: Int {
        books.filter { $0.currentPage < $0.totalPage }.count
    }
    
    var body: some View {
        ZStack {
            Color(red: 0.96, green: 0.95, blue: 0.95)
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 18) {
                    Image(systemName: "book.closed")
                        .font(.system(size: 21))
                    
                    Text("Profile")
                        .font(.system(size: 24, weight: .bold, design: .serif))
                }
                
                Spacer()
                    .frame(height: 20)
                
                VStack(spacing: 10) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 100))
                        .foregroundStyle(.black)
                    
                    Text(userName.isEmpty ? "Reader" : userName)
                        .font(.system(size: 18, weight: .bold, design: .serif))
                }
                .frame(maxWidth: .infinity)
                
                HStack(spacing: 14) {
                    StatCard(
                        icon: "books.vertical.fill",
                        number: finishedBooks,
                        title: "Books Finished",
                        iconColor: Color(red: 0.38, green: 0.50, blue: 0.40)
                    )
                    
                    StatCard(
                        icon: "book.fill",
                        number: currentlyReading,
                        title: "Currently Reading",
                        iconColor: Color(red: 0.69, green: 0.51, blue: 0.52)
                    )
                }
                
                Image("quotes")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Spacer()
            }
            .padding(.horizontal, 24)
        }
    }
}

struct StatCard: View {
    let icon: String
    let number: Int
    let title: String
    let iconColor: Color
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 38))
                .foregroundStyle(iconColor)
            
            Text("\(number)")
                .font(.system(size: 20, weight: .bold))
            
            Text(title)
                .font(.system(size: 12, weight: .bold))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 130)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    ProfileView(
        books: [
            Book(
                coverName: "book1",
                title: "Sample Finished Book",
                author: "Read Today",
                currentPage: 240,
                totalPage: 240
            ),
            Book(
                coverName: "book2",
                title: "Sample Current Book",
                author: "Read Today",
                currentPage: 80,
                totalPage: 320
            )
        ],
        userName: "Fira"
    )
}
