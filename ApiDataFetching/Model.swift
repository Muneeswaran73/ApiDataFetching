//
//  Model.swift
//  Task_003
//
//  Created by Sabari Velan on 20/09/25.
//

import SwiftUI
import Foundation

struct Item: Codable, Identifiable{
        let id: String
        let author: String
        let width: Int
        let height: Int
        let download_url: String
}
