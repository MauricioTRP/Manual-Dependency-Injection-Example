//
//  PostsRepositoryProtocol.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation
import Combine

protocol PostsRepositoryProtocol {
    func getPosts() -> AnyPublisher<[PostsModel], Error>
    
    init(
        remoteDataSource: DataSourceProtocol,
        localDataSource: DataSourceProtocol
    )
}
