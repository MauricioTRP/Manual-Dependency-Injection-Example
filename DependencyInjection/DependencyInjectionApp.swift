//
//  DependencyInjectionApp.swift
//  DependencyInjection
//
//  Created by Mauricio Fuentes Bravo on 07-11-25.
//

import SwiftUI

@main
struct DependencyInjectionApp: App {
    let appContainer = AppContainer.default()
    
    var body: some Scene {
        WindowGroup {
            ContentView(repo: appContainer.postsRepository)
        }
    }
}
