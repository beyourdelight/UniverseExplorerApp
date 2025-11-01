//
//  SpaceOverviewViewController.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 6/12/2567 BE.
//

import UIKit

class SpaceOverviewViewController: UIViewController {
    // MARK: - IBOutlets
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var spaceImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var orbitLabel: UILabel!
    @IBOutlet weak var descriptionTextView: UITextView!
    @IBOutlet weak var distanceFromEarthLabel: UILabel!
    @IBOutlet weak var goToWebsiteButton: UIButton!
    @IBOutlet weak var backgroundView: UIView!
    // MARK: - Properties
    var viewModel: SpaceOverviewViewModel?

    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        customizeBackButton()
        
        backgroundView.layer.cornerRadius = 10 // ใส่ค่าตามที่ต้องการ เช่น 10
        backgroundView.layer.masksToBounds = true
        
        spaceImageView.layer.cornerRadius = 10
        spaceImageView.layer.masksToBounds = true
    }
    
    // MARK: - Setup Methods
    private func setupUI() {
        guard let viewModel = viewModel else {
            print("ViewModel is not set.")
            return
        }
        
        // Update UI with data from the ViewModel
        nameLabel.text = viewModel.name
        orbitLabel.text = viewModel.orbit
        descriptionTextView.text = viewModel.description
        distanceFromEarthLabel.text =  viewModel.distanceFromEarth
        temperatureLabel.text = viewModel.temperature
        
        // Load the image
        if let url = viewModel.imageURL {
            fetchImage(from: url)
        }
    }
    
    // MARK: - Helper Methods
    private func fetchImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            if let error = error {
                print("Error loading image: \(error)")
                return
            }
            
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.spaceImageView.image = image
                }
            }
        }.resume()
    }
    
    // MARK: - Actions
    @IBAction func goToWebsiteTapped(_ sender: UIButton) {
        guard let link = viewModel?.link, // Get the URL string from the viewModel
              let url = URL(string: link) else { // Convert the string to a URL
            // If there's no valid URL, notify the user
            let alert = UIAlertController(
                title: "No Website Available",
                message: "This planet doesn't have a valid website associated.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
            return
        }

        // Open the URL if valid
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            print("Invalid URL: \(url)")
        }
    }
    private func customizeBackButton() {
        // Create a custom back button using Xcode SF Symbols
        let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .semibold, scale: .large)
        let backButton = UIBarButtonItem(image: UIImage(systemName: "chevron.backward.circle", withConfiguration: config), style: .plain, target: self, action: #selector(backButtonTapped))
        backButton.tintColor = .black // สีปุ่ม Back
        navigationItem.leftBarButtonItem = backButton
        
        
        // Optional: Customize the appearance of the back button
        backButton.tintColor = .black // Change color if needed

        // Assign the custom button as the back button
        navigationItem.leftBarButtonItem = backButton
    }

    // MARK: - Back Button Action
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }

}
