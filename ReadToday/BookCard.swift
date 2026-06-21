//
//  BookCard.swift
//  ReadToday
//
//  Created by Fira on 19/06/26.
//

import SwiftUI

struct BookCard: View {
    let book: Book
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(book.coverName)
                .resizable()
                .scaledToFill()
                .frame(width: 70, height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(book.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("PrimaryText"))
                    .lineLimit(nil)
                
                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(Color("SecondaryText"))
                    .lineLimit(nil)
                
                Spacer(minLength: 8)
                
                HStack {
                    Text(book.progressText)
                    Spacer()
                    Text(book.pageText)
                }
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(Color("PrimaryText"))
                
                ProgressView(value: book.progress)
                    .tint(Color("AccentColorAccessible"))
                    .accessibilityLabel("Reading progress")
                    .accessibilityValue(book.progressText)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color("CardBorder"), lineWidth: 1)
        }
        .accessibilityElement(children: .combine)
    }
}
