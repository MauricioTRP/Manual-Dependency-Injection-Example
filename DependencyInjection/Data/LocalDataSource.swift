//
//  LocalDataSource.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation
import Combine

class LocalDataSource : DataSourceProtocol {
    var posts: [PostsModel] = [
        .init(userId: 1, id: 12341234, title: "First Title", body: "First Post"),
        .init(userId: 1, id: 12341434, title: "Second Title", body: "Second Post"),
        .init(userId: 1, id: 12341634, title: "Third Title", body: "Third Post"),
        .init(userId: 1, id: 12341934, title: "Fourth Title", body: "Fourth Post"),
    ]

    func getData() -> AnyPublisher<[PostsModel], Error> {
        Just(posts)
            .delay(for: .milliseconds(Int.random(in: 0...30)), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
