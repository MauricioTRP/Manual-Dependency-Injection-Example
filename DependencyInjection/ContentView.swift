//
//  ContentView.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import SwiftUI
import Foundation

struct ContentView: View {
    @State private var vm: ViewModel
    
    init(repo: PostsRepositoryProtocol) {
        vm = .init(repo: repo)
    }
    
    var body: some View {
        VStack {
            Text("Jelou")
            List(vm.posts, id: \.id) { post in
                Text(post.title)
            }
        }
        .padding()
    }
}

#Preview {
    let appContainer = AppContainer.default()
    
    ContentView(repo: appContainer.postsRepository)
}

