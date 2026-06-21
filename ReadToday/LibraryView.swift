//
//  LibraryView.swift
//  ReadToday
//
//  Created by Fira on 12/06/26.
//

import SwiftUI

struct LibraryView: View {
    @Binding var books: [Book]
    @State private var selectedFilter = "All"
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 22) {
                header
                
                Picker("Filter", selection: $selectedFilter) {
                    Text("All").tag("All")
                    Text("Reading").tag("Reading")
                    Text("Finished").tag("Finished")
                }
                .pickerStyle(.segmented)
                
                Text("My Books")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("PrimaryText"))
                
                if books.isEmpty {
                    emptyState
                } else {
                    ScrollView {
                        VStack(spacing: 18) {
                            ForEach($books) { $book in
                                if shouldShow(book) {
                                    NavigationLink {
                                        BookDetailView(book: $book)
                                    } label: {
                                        BookCard(book: book)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(.bottom, 120)
                    }
                }
            }
            .padding(.horizontal, 24)
        }
    }
    
    private var header: some View {
        HStack {
            Image(systemName: "book.closed")
                .font(.title3)
                .foregroundStyle(Color("PrimaryText"))
                .accessibilityHidden(true)
            
            Spacer()
            
            Text("Library")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color("PrimaryText"))
            
            Spacer()
            
            NavigationLink {
                SelectBookView(books: $books)
            } label: {
                Image(systemName: "plus")
                    .font(.title3)
                    .foregroundStyle(Color("PrimaryText"))
                    .frame(width: 44, height: 44)
            }
            .accessibilityLabel("Add book")
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 20) {
            Spacer()
            
            VStack(spacing: 6) {
                Text("No Books")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("PrimaryText"))
                
                Text("Start by adding a book.")
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color("SecondaryText"))
            }
            
            Spacer()
            
            NavigationLink {
                SelectBookView(books: $books)
            } label: {
                Text("Add a book")
                    .font(.headline)
                    .foregroundStyle(Color("ButtonText"))
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 51)
                    .background(Color("ButtonBackground"))
                    .clipShape(Capsule())
            }
            .padding(.bottom, 50)
        }
    }
    
    private func shouldShow(_ book: Book) -> Bool {
        if selectedFilter == "Reading" {
            return book.currentPage < book.totalPage
        } else if selectedFilter == "Finished" {
            return book.currentPage == book.totalPage
        } else {
            return true
        }
    }
}

#Preview {
    LibraryView(books: .constant([]))
}
