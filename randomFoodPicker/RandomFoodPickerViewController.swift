//
//  RandomFoodPickerViewController.swift
//  randomFoodPicker
//
//  Created by Hui Fan on 2025/8/14.
//

import UIKit
//import SwiftUI

class RandomFoodPickerViewController: UIViewController {

    let foodNameArray: [String] = ["steak", "hamburger", "fries", "salad", "hotpot", "spaghetti", "beefNoodle", "ramen", "sushi", "pizza"]
    
    @IBOutlet weak var foodNameLabel: UILabel!
    @IBOutlet weak var foodPictureImageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func decide(_ sender: Any) {
        let foodIndex: Int = Int.random(in: 0..<foodNameArray.count)
        foodNameLabel.text = foodNameArray[foodIndex]
        foodPictureImageView.image = UIImage(named: foodNameArray[foodIndex])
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

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateViewController(withIdentifier: "RandomFoodPickerViewController") as! RandomFoodPickerViewController
}
