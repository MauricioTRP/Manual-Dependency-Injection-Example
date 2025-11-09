//
//  DataSourceProtocol.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Combine

protocol DataSourceProtocol {
    func getData() -> AnyPublisher<[PostsModel], Error>
}
