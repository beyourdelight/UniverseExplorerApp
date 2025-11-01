//
//  GameLevelView.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 4/12/2567 BE.
//

import Foundation
import UIKit
class GameLevelViewController: UIViewController  {
    
    
    public static func initStoryboard() -> GameLevelViewController? {
        let storyboard = UIStoryboard(name: "GameLevelView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "GameLevelView") as? GameLevelViewController
    }
   
    @IBAction func playGameButton(_ sender: Any) {
        guard let vc = GameQuizzViewController.initStoryboard() else{
            return
        }
    
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
