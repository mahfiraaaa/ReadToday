//
//  Book.swift
//  ReadToday
//
//  Created by Fira on 18/06/26.
//

import Foundation

struct Book: Identifiable {
    let id = UUID()
    let coverName: String
    let title: String
    let author: String
    var currentPage: Int
    let totalPage: Int
    
    var progress: Double {
        Double(currentPage) / Double(totalPage)
    }
    
    var progressText: String {
        "\(Int(progress * 100))% complete"
    }
    
    var pageText: String {
        "Page \(currentPage) of \(totalPage)"
    }
}
