//
//  SelectedBookView.swift
//  ReadToday
//
//  Created by Fira on 14/06/26.
//
////

import SwiftUI

struct SelectBookView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Binding var books: [Book]
    
    let bookOptions: [Book] = [
        Book(
            coverName: "book1",
            title: "Days at the Morisaki Bookshop",
            author: "Satoshi Yagisawa",
            currentPage: 0,
            totalPage: 160
        ),

        Book(
            coverName: "book2",
            title: "The Alchemist",
            author: "Paulo Coelho",
            currentPage: 0,
            totalPage: 208
        ),

        Book(
            coverName: "book3",
            title: "Veronika Decides to Die",
            author: "Paulo Coelho",
            currentPage: 0,
            totalPage: 224
        ),

        Book(
            coverName: "book4",
            title: "Pride and Prejudice",
            author: "Jane Austen",
            currentPage: 0,
            totalPage: 432
        ),

        Book(
            coverName: "book5",
            title: "Blue Sisters",
            author: "Coco Mellors",
            currentPage: 0,
            totalPage: 352
        ),

        Book(
            coverName: "book6",
            title: "Cleopatra and Frankenstein",
            author: "Coco Mellors",
            currentPage: 0,
            totalPage: 384
        ),

        Book(
            coverName: "book7",
            title: "More Days at the Morisaki Bookshop",
            author: "Satoshi Yagisawa",
            currentPage: 0,
            totalPage: 167
        ),

        Book(
            coverName: "book8",
            title: "Crying in H Mart",
            author: "Michelle Zauner",
            currentPage: 0,
            totalPage: 256
        ),

        Book(
            coverName: "book9",
            title: "Yellowface",
            author: "R. F. Kuang",
            currentPage: 0,
            totalPage: 336
        ),

        Book(
            coverName: "book10",
            title: "The Bell Jar",
            author: "Sylvia Plath",
            currentPage: 0,
            totalPage: 288
        ),

        Book(
            coverName: "book11",
            title: "The Seven Year Slip",
            author: "Ashley Poston",
            currentPage: 0,
            totalPage: 352
        ),

        Book(
            coverName: "book12",
            title: "Looking for Alaska",
            author: "John Green",
            currentPage: 0,
            totalPage: 240
        ),

        Book(
            coverName: "book13",
            title: "Jakarta Sebelum Pagi",
            author: "Ziggy Zezsyazeoviennazabrizkie",
            currentPage: 0,
            totalPage: 236
        ),

        Book(
            coverName: "book14",
            title: "Laut Bercerita",
            author: "Leila S. Chudori",
            currentPage: 0,
            totalPage: 400
        ),

        Book(
            coverName: "book15",
            title: "Aroma Karsa",
            author: "Dee Lestari",
            currentPage: 0,
            totalPage: 724
        )
    ]
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                header
                
                ScrollView {
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible(), spacing: 12)
                        ],
                        spacing: 16
                    ) {
                        ForEach(bookOptions) { book in
                            bookOptionCard(book)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 140)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private func bookOptionCard(_ book: Book) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(book.coverName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: dynamicTypeSize.isAccessibilitySize ? 150 : 180)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .accessibilityHidden(true)
            
            Text(book.title)
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundStyle(Color("PrimaryText"))
                .lineLimit(dynamicTypeSize.isAccessibilitySize ? 1 : 2)
            
            Text(book.author)
                .font(.caption)
                .foregroundStyle(Color("SecondaryText"))
                .lineLimit(1)
            
            Spacer(minLength: 8)
            
            Button {
                books.append(book)
                dismiss()
            } label: {
                Label("Add", systemImage: "plus")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color("ButtonText"))
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 44)
                    .background(Color("ButtonBackground"))
                    .clipShape(Capsule())
            }
            .accessibilityLabel("Add \(book.title)")
        }
        .padding(10)
        .frame(minHeight: dynamicTypeSize.isAccessibilitySize ? 380 : 300)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color("CardBorder"), lineWidth: 1)
        }
    }
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 20) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.headline)
                    .foregroundStyle(Color("PrimaryText"))
                    .frame(width: 44, height: 44)
                    .background(Color("CardBackground"))
                    .clipShape(Circle())
            }
            .accessibilityLabel("Back to library")
            
            Text("Select Book")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color("PrimaryText"))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
        .padding(.bottom, 16)
    }
}
#Preview {
    SelectBookView(books: .constant([]))
}
