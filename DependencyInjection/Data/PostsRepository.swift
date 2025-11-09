//
//  PostsRepository.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation
import Combine

class PostsRepository : PostsRepositoryProtocol {
    private let remoteDataSource: DataSourceProtocol
    private let localDataSource: DataSourceProtocol
    
    required init(
        remoteDataSource: DataSourceProtocol,
        localDataSource: DataSourceProtocol
    ) {
        self.localDataSource = localDataSource
        self.remoteDataSource = remoteDataSource
    }
    
    func getPosts() -> AnyPublisher<[PostsModel], Error> {
        let initial = localDataSource
            .getData()
            .receive(on: DispatchQueue.main)
        
        let updated = remoteDataSource
            .getData()
            .eraseToAnyPublisher()
        
        return initial
            .append(updated)
            .scan([]) { acc, next in
                var byId = Dictionary(uniqueKeysWithValues: acc.map{ ($0.id, $0) })
                next.forEach { byId[$0.id] = $0 }
                return Array(byId.values)
            }
            .eraseToAnyPublisher()
    }
}
