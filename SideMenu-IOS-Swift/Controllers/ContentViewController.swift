//
//  ContentViewController.swift
//  SideMenu-IOS-Swift
//
//  Created for ContentViewController with SegmentedPageContainer
//

import UIKit

class ContentViewController: UIViewController {
    
    // MARK: - Properties
    
    private var segmentedPageContainer: SegmentedPageContainer!
    
    // Expose currentPageIndex for MainContainerViewController to check
    var currentPageIndex: Int {
        return segmentedPageContainer?.currentIndex ?? 0
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupSegmentedPageContainer()
    }
    
    // MARK: - Setup Methods
    
    private func setupView() {
        view.backgroundColor = .systemBackground
    }
    
    private func setupSegmentedPageContainer() {
        // Create SegmentedPageContainer
        segmentedPageContainer = SegmentedPageContainer()
        segmentedPageContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(segmentedPageContainer)
        
        // Setup constraints
        NSLayoutConstraint.activate([
            segmentedPageContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            segmentedPageContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            segmentedPageContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            segmentedPageContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        // Create view controllers
        // Load HomeViewController from storyboard (has @IBOutlet)
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let homeVC = storyboard.instantiateViewController(withIdentifier: "HomeViewController") as! HomeViewController
        let viewBVC = ViewBViewController()
        
        // Configure SegmentedPageContainer
        segmentedPageContainer.configUI(
            titles: ["Home", "View B"],
            viewControllers: [homeVC, viewBVC],
            parent: self,
            defaultIndex: 0
        )
        
        // Optional: Handle tab change callback
        segmentedPageContainer.onTabChanged = { [weak self] index in
            print("Tab changed to index: \(index)")
        }
    }
}

