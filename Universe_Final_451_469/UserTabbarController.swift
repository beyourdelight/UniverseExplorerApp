//
//  UserTabbarController.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 6/12/2567 BE.
//

import UIKit

class UserTabbarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        configureTabs()
    }
    
    private func configureTabs(){ //หน้าที่เราจะเปิดไป
        let vc1 = HomepageViewController.initStoryboard() ?? UIViewController()
        let vc2 = ArticleViewController.initStoryboard() ?? UIViewController()
        let vc3 = GameLevelViewController.initStoryboard() ?? UIViewController()
        let vc4 = ProfileViewController.initStoryboard() ?? UIViewController()
        
        //ตั้งค่าไอคอน
        vc1.tabBarItem.image = UIImage(systemName: "house")
        vc2.tabBarItem.image = UIImage(systemName: "newspaper")
        vc3.tabBarItem.image = UIImage(systemName: "gamecontroller")
        vc4.tabBarItem.image = UIImage(systemName: "person")
        
        
        //หน้าที่เราจะเปลี่ยนไป เพื่อใช้ nav ได้ด้วย
        let nav1 = UINavigationController(rootViewController: vc1)
        let nav2 = UINavigationController(rootViewController: vc2)
        let nav3 = UINavigationController(rootViewController: vc3)
        let nav4 = UINavigationController(rootViewController: vc4)
        
        tabBar.tintColor = .label //ใช้สีที่เหมาะสมกับธีมของแอป (สีดำหรือสีขาว)
        tabBar.backgroundColor = .white
        
        setViewControllers([nav1,nav2,nav3,nav4], animated: true)
        //ตั้งค่ามุมมองที่แสดงในแท็บบา
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
