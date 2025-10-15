//
//  NetworkError.swift
//  AnimalsTestApp
//
//  Created by Sofia Gorlata on 15.10.2025.
//

import Foundation

enum NetworkError: Error {
    case badUrl
    case decodingError
    case noData
    
    var errorDescription: String {
        switch self {
        case .badUrl:
            return "Something went wrong"
        case .decodingError:
            return "Something went wrong during updating"
        case .noData:
            return "No data"
        }
    }
}
