//
//  AppContainer.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation

class AppContainer {
    let makeRemoteDataSource: () -> DataSourceProtocol
    let makeLocalDataSource: () -> DataSourceProtocol
    let makePostsRepository: (
        _ remote: DataSourceProtocol,
        _ local: DataSourceProtocol
    ) -> PostsRepositoryProtocol
    
    lazy var postsRepository: PostsRepositoryProtocol = {
        makePostsRepository(
            makeRemoteDataSource(),
            makeLocalDataSource()
        )
    } ()
    
    init(
        makeRemoteDataSource: @escaping () -> DataSourceProtocol,
        makeLocalDataSource: @escaping () -> DataSourceProtocol,
        makePostsRepository: @escaping (
            _ remote: DataSourceProtocol,
            _ local: DataSourceProtocol
        ) -> PostsRepositoryProtocol = {
            PostsRepository(
                remoteDataSource: $0,
                localDataSource: $1
            )
        }
    ) {
        self.makeLocalDataSource = makeLocalDataSource
        self.makeRemoteDataSource = makeRemoteDataSource
        self.makePostsRepository = makePostsRepository
    }
}

extension AppContainer {
    static func `default`() -> AppContainer {
        AppContainer(
            makeRemoteDataSource: {
                RemoteDataSource(url: URL(string: "https://jsonplaceholder.typicode.com/posts")!)
            },
            makeLocalDataSource: {
                LocalDataSource()
            }
        )
    }
}
