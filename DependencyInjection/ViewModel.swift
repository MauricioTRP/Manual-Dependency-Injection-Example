//
//  ViewModel.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import Foundation
import Combine

@MainActor
@Observable
class ViewModel {
    var posts: [PostsModel] = []
    var cancellables: Set<AnyCancellable> = []
    private let repo : PostsRepositoryProtocol
    
    init(repo: PostsRepositoryProtocol) {
        self.repo = repo
        
        loadPosts()
    }
    
    private func loadPosts() {
        repo.getPosts()
            .sink(receiveCompletion: { _ in },
                  receiveValue: { [weak self] posts in
                self?.posts = posts
            })
            .store(in: &cancellables)
    }
}
