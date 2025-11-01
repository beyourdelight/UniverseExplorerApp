import UIKit
import Firebase

class ArticleViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    public static func initStoryboard() -> ArticleViewController? {
        let storyboard = UIStoryboard(name: "ArticleView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "ArticleView") as? ArticleViewController
    }
    
    @IBOutlet weak var tableView: UITableView!
    
    var articles: [Article] = [] //ดึงมาจาก Firestore
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        fetchArticles()
        let nib = UINib(nibName: "ArticleTableViewCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: ArticleTableViewCell.identifier)
        
    }
    
    func fetchArticles() {
        let db = Firestore.firestore() //เรียกใช้งาน Firestore Database
        db.collection("Article").getDocuments { (snapshot, error) in
            if let error = error {
                //ดึงเอกสารทั้งหมดจากคอลเลกชันชื่อ "Article"
                print("Error fetching articles: \(error)")
                return
            }
            
            self.articles = snapshot?.documents.compactMap { document -> Article? in
               // ฟังก์ชันที่ช่วยกรองและแปลงค่าในอาร์เรย์ ตัวอย่างนี้ใช้เพื่อตรวจสอบว่าข้อมูลในแต่ละเอกสารมีค่าที่ต้องการครบหรือไม่ และแปลงเอกสารเป็นอ็อบเจ็กต์ Article
                let data = document.data()
                guard let name = data["name"] as? String,
                      let details = data["details"] as? String,
                      let image = data["image"] as? String,
                      let link = data["link"] as? String,
                      let date = data["date"] as? String else {
                    return nil
                }
                return Article(name: name, details: details, image: image, link: link, date: date)
            } ?? []
            print ("data fetched")
            
            DispatchQueue.main.async {
                self.tableView.reloadData()
                //อัปเดต UI (เช่น tableView.reloadData()) บน Main Thread
            }
            print("Articles fetched")
        }
    }
    
    // TableView DataSource Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return articles.count
    }
    //กำหนดค่าของแต่ละเซลล์ใน tableView ด้วยข้อมูลจาก articles
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "articleCell", for: indexPath) as! ArticleTableViewCell
        let article = articles[indexPath.row]
        
        // Configure the cell
        cell.configCell(title: article.name)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedArticle = articles[indexPath.row] // รับบทความที่เลือก
        
        // ใช้ UIStoryboard ในการเรียก ViewController
        let storyboard = UIStoryboard(name: "ArticleOverview", bundle: .main)
        guard let articleOverviewVC = storyboard.instantiateViewController(withIdentifier: "ArticleOverview") as? ArticleOverviewViewController else {
            print("Error: Could not instantiate ArticleOverviewViewController")
            return
        }
        
        // ส่งข้อมูลบทความไปยัง ArticleOverviewViewController
        articleOverviewVC.article = selectedArticle
        
        // Push หรือ Present ViewController
        navigationController?.pushViewController(articleOverviewVC, animated: true)
    }
    
    
}

