//
//  TabBarController.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 29/10/25.
//

import UIKit

class TabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    func setupVCs() {
        viewControllers = [
            createNavController(for: ArmarioController(), title: NSLocalizedString("Armario", comment: ""), image: UIImage(systemName: "tshirt")!),
            createNavController(for: AddController(), title: NSLocalizedString("Añadir", comment: ""), image: UIImage(systemName: "plus.app")!),
            createNavController(for: OutfitsController(), title: NSLocalizedString("Outfits", comment: ""), image: UIImage(systemName: "star.circle")!),
            createNavController(for: SavedController(), title: NSLocalizedString("Guardados", comment: ""), image: UIImage(systemName: "folder")!)
        ]
    }
    
    fileprivate func createNavController(for rootViewController: UIViewController,title: String,image: UIImage) -> UIViewController {
        let navController = UINavigationController(rootViewController: rootViewController)
        navController.tabBarItem.title = title
        navController.tabBarItem.image = image
        navController.navigationBar.prefersLargeTitles = true
        //rootViewController.navigationItem.title = title
        return navController
    }
    
}
