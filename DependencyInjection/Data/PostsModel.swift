//
//  PstsModel.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation

struct PostsModel : Identifiable, Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
