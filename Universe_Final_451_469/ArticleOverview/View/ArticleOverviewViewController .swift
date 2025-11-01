
import UIKit
import FirebaseFirestore
import Firebase

class ArticleOverviewViewController: UIViewController {
    
    // ใช้สำหรับเรียกจาก Storyboard
    public static func initStoryboard() -> ArticleOverviewViewController? {
        let storyboard = UIStoryboard(name: "ArticleOverview", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "ArticleOverview") as? ArticleOverviewViewController
    }
    
    var article: Article? // ตัวแปรสำหรับเก็บข้อมูลบทความที่จะใช้แสดงใน View

    
    @IBOutlet weak var detailsTextsView: UITextView! // TextView สำหรับแสดงรายละเอียดบทความ
    @IBOutlet weak var titleLabel: UILabel! // Label สำหรับแสดงชื่อบทความ
    @IBOutlet weak var articleImageView: UIImageView!  // ImageView สำหรับแสดงรูปภาพบทความ
    @IBOutlet weak var dateLabel: UILabel! // Label สำหรับแสดงวันที่บทความ
    @IBOutlet weak var viewArticleButton: UIButton! // ปุ่มสำหรับเปิดบทความในเบราว์เซอร์
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // ตรวจสอบและอัปเดต UI
        setupView()
        //Back Button (UINav)
        let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .semibold, scale: .large)
        let backButton = UIBarButtonItem(image: UIImage(systemName: "chevron.backward.circle", withConfiguration: config), style: .plain, target: self, action: #selector(backButtonTapped))
        backButton.tintColor = .black // สีปุ่ม Back
        navigationItem.leftBarButtonItem = backButton // เพิ่มปุ่ม Back ไปที่ Navigation Bar
    }
    
    @objc func backButtonTapped() {
        navigationController?.popViewController(animated:true)
    }
    
    private func setupView() {
        // ตรวจสอบว่ามีข้อมูล article หรือไม่
        guard let article = article else {
            print("Error: No article found")
            return
        }
        
        // อัปเดต UI
        DispatchQueue.main.async {
            self.titleLabel.text = article.name
            self.detailsTextsView.text = article.details
            self.dateLabel.text = article.date
            
            // ดึงรูปภาพจาก URL และตั้งค่าให้ UIImageView
            self.fetchImageFromFirestore(imageURL: article.image)
        }
        
        // ตั้ง action สำหรับปุ่ม View Article
        viewArticleButton.addTarget(self, action: #selector(viewArticleTapped), for: .touchUpInside)
    }
    
    private func fetchImageFromFirestore(imageURL: String) {
        guard let url = URL(string: imageURL) else {
            print("Invalid URL: \(imageURL)")
            return
        }
        
        // ใช้ URLSession ดึงข้อมูลรูปภาพ
        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            if let error = error {
                print("Error downloading image: \(error)")
                return
            }
            
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.articleImageView.image = image
                }
            } else {
                print("Error: Could not convert data to image")
            }
        }.resume()
    }
    
    @objc private func viewArticleTapped() {
        guard let article = article, let url = URL(string: article.link) else {
            print("Invalid article link")
            return
        }
        UIApplication.shared.open(url)
    }
}
