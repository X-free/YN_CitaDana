//
//  CitaTabController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/18.
//

import Foundation


class CitaNavigationController: UINavigationController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func pushViewController(_ viewController: UIViewController, animated: Bool) {
        viewController.hidesBottomBarWhenPushed = viewControllers.count > 0
        super.pushViewController(viewController, animated: animated)
    }
}


class CitaTabController: UITabBarController,UITabBarControllerDelegate {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        delegate = self
        view.backgroundColor = .white

        tabBar.tintColor = UIColor.clear
        
        let delegatePage = CitaNavigationController.init(rootViewController: CitaHomeController())
        delegatePage.tabBarItem.image = UIImage.init(named: "citamain0")
        delegatePage.tabBarItem.selectedImage = UIImage.init(named: "citamain1")
        
        let guidOrder = CitaNavigationController.init(rootViewController: CitaOrderViewController())
        guidOrder.tabBarItem.image = UIImage.init(named: "citarecod0")
        guidOrder.tabBarItem.selectedImage = UIImage.init(named: "citarecod1")
        
        let batchLine = CitaNavigationController.init(rootViewController: CitaMinePageController())
        batchLine.tabBarItem.image = UIImage.init(named: "citamine0")
        batchLine.tabBarItem.selectedImage = UIImage.init(named: "citamine")
                
        viewControllers = [delegatePage, guidOrder, batchLine]
        
    }
    
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
       
        guard let babel = UserDefaults.standard.string(forKey: "babel"), babel.isEmpty == false else {
            CitaDanaTool.currentTopViewController().navigationController?.pushViewController(CitaLoginController(), animated: true)
            return false
        }
        
        return true
    }
}
