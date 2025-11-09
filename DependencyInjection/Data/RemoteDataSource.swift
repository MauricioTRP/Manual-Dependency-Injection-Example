//
//  RemoteDataSource.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation
import Combine

class RemoteDataSource : DataSourceProtocol {
    let url: URL
    
    init(url: URL) {
        self.url = url
    }
    
    func getData() -> AnyPublisher<[PostsModel], any Error> {
        URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [PostsModel].self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
}
