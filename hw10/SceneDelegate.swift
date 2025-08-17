//
//  SceneDelegate.swift
//  hw10
//
//  Created by Виктория  on 10.08.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = UINavigationController(rootViewController: FirstController(currentString: "Привет из первого контроллера"))
        window.makeKeyAndVisible()
        self.window = window
    }
    
}
