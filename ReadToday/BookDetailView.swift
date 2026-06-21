//
//  BookDetailView.swift
//  ReadToday
//
//  Created by Fira on 18/06/26.
//

import SwiftUI

struct BookDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var book: Book
    @State private var readToday = ""
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    header
                    
                    VStack(spacing: 8) {
                        Image(book.coverName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 165, height: 250)
                            .cornerRadius(12)
                            .accessibilityHidden(true)
                        
                        Text(book.title)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(Color("PrimaryText"))
                            .multilineTextAlignment(.center)
                            .lineLimit(nil)
                        
                        Text(book.author)
                            .font(.subheadline)
                            .foregroundStyle(Color("SecondaryText"))
                    }
                    .frame(maxWidth: 220)
                    .padding(.top, 16)
                    
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Reading Progress")
                            .font(.headline)
                            .foregroundStyle(Color("PrimaryText"))
                        
                        HStack {
                            Text("\(Int(book.progress * 100))%")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundStyle(Color("PrimaryText"))
                            
                            Spacer()
                            
                            Text(book.pageText)
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundStyle(Color("PrimaryText"))
                        }
                        
                        ProgressView(value: book.progress)
                            .tint(Color("AccentColorAccessible"))
                            .accessibilityLabel("Reading progress")
                            .accessibilityValue(book.progressText)
                    }
                    .padding(22)
                    .background(Color("CardBackground"))
                    .cornerRadius(16)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color("CardBorder"), lineWidth: 1)
                    }
                    .padding(.horizontal, 24)
                    
                    VStack(alignment: .leading, spacing: 14) {
                        Text("How many pages today?")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(Color("PrimaryText"))
                        
                        Text("Enter the number of pages you have read today.")
                            .font(.body)
                            .foregroundStyle(Color("SecondaryText"))
                        
                        TextField("E.g. 12", text: $readToday)
                            .font(.body)
                            .keyboardType(.numberPad)
                            .padding()
                            .frame(minHeight: 52)
                            .background(Color("CardBackground"))
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("CardBorder"), lineWidth: 1)
                            }
                            .cornerRadius(12)
                            .accessibilityLabel("Pages read today")
                        
                        Button {
                            updateProgress()
                        } label: {
                            Text("Update Progress")
                                .font(.headline)
                                .foregroundStyle(Color("ButtonText"))
                                .frame(maxWidth: .infinity)
                                .frame(minHeight: 52)
                                .background(Color("ButtonBackground"))
                                .clipShape(Capsule())
                        }
                        .accessibilityLabel("Update reading progress")
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 24)
                    
                    Color.clear
                        .frame(height: 80)
                }
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
    }
    
    private var header: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.headline)
                    .foregroundStyle(Color("PrimaryText"))
                    .frame(width: 44, height: 44)
                    .background(Color("CardBackground"))
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.08), radius: 12, y: 4)
            }
            .accessibilityLabel("Back to library")
            
            Spacer()
            
            Text("Library")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color("PrimaryText"))
            
            Spacer()
            
            Color.clear
                .frame(width: 44, height: 44)
        }
        .padding(.horizontal, 24)
    }
    
    private func updateProgress() {
        guard let pages = Int(readToday) else { return }
        
        let newPage = book.currentPage + pages
        book.currentPage = min(newPage, book.totalPage)
        
        readToday = ""
    }
}

#Preview {
    NavigationStack {
        BookDetailView(
            book: .constant(
                Book(
                    coverName: "book1",
                    title: "Days at the Morisaki Bookshop",
                    author: "Satoshi Yagisawa",
                    currentPage: 120,
                    totalPage: 160
                )
            )
        )
    }
    .preferredColorScheme(.light)
}
