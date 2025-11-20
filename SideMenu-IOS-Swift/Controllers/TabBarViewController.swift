//
//  TabBarViewController.swift
//  SideMenu-IOS-Swift
//
//  Created for TabBarController with tabs management
//

import UIKit

class TabBarViewController: UITabBarController {
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        setupAppearance()
    }
    
    // MARK: - Setup Methods
    
    private func setupTabs() {
        // Tab 1: ContentViewController (programmatically)
        let contentVC = ContentViewController()
        contentVC.title = "Content"
        let contentNav = UINavigationController(rootViewController: contentVC)
        contentNav.tabBarItem = UITabBarItem(title: "Content", image: UIImage(systemName: "house.fill"), tag: 0)
        
        // Tab 2: Music
        let musicVC = UIViewController()
        musicVC.view.backgroundColor = .systemPurple
        musicVC.title = "Music"
        let musicNav = UINavigationController(rootViewController: musicVC)
        musicNav.tabBarItem = UITabBarItem(title: "Music", image: UIImage(systemName: "music.note"), tag: 1)
        
        // Tab 3: Movies
        let moviesVC = UIViewController()
        moviesVC.view.backgroundColor = .systemOrange
        moviesVC.title = "Movies"
        let moviesNav = UINavigationController(rootViewController: moviesVC)
        moviesNav.tabBarItem = UITabBarItem(title: "Movies", image: UIImage(systemName: "film.fill"), tag: 2)
        
        // Tab 4: Books
        let booksVC = UIViewController()
        booksVC.view.backgroundColor = .systemGreen
        booksVC.title = "Books"
        let booksNav = UINavigationController(rootViewController: booksVC)
        booksNav.tabBarItem = UITabBarItem(title: "Books", image: UIImage(systemName: "book.fill"), tag: 3)
        
        // Set view controllers
        self.viewControllers = [contentNav, musicNav, moviesNav, booksNav]
    }
    
    private func setupAppearance() {
        // Configure tab bar appearance
        self.tabBar.tintColor = .systemBlue
        self.tabBar.unselectedItemTintColor = .gray
    }
}

