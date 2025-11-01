//
//  HomepageViewController.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 4/12/2567 BE.
//

import UIKit
import FirebaseFirestore
import FirebaseAuth

class HomepageViewController: UIViewController {
    
    // MARK: - Static Initializer
    /// ฟังก์ชันสำหรับสร้าง ViewController จาก Storyboard
    public static func initStoryboard() -> HomepageViewController? {
        let storyboard = UIStoryboard(name: "HomepageView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "HomepageView") as? HomepageViewController
    }
    
    // MARK: - IBOutlets
    /// ตัวเชื่อมต่อ UI จาก Storyboard
    @IBOutlet weak var showNameLabel: UILabel!
    @IBOutlet weak var button4: UIButton!
    @IBOutlet weak var button3: UIButton!
    @IBOutlet weak var button2: UIButton!
    @IBOutlet weak var button1: UIButton!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var segmentedControl: UISegmentedControl!
    
    // MARK: - Properties
    /// ตัวแปร ViewModel สำหรับการจัดการข้อมูล
    private let viewModel = HomepageViewModel() // ใช้สำหรับดึงและจัดการข้อมูลดาวเคราะห์
    /// เก็บรายการดาวเคราะห์ปัจจุบันที่จะแสดงใน Collection View
    private var currentPlanets: [Planet] = [] // รายการดาวเคราะห์ที่จะแสดงผลในหน้าจอ ในโฮมโมเดล
    /// ตัวแปรเก็บหมวดหมู่ที่เลือกใน Segmented Control
    private var selectedCategory: Int = 0 // หมวดหมู่ที่ผู้ใช้เลือก
    /// เก็บลิงก์ของปุ่มต่าง ๆ
    private var buttonLinks: [String] = [] // ลิงก์ URL ที่จะเปิดเมื่อกดปุ่ม
    
    
    // MARK: - View Lifecycle
    /// ฟังก์ชันที่เรียกใช้เมื่อ View ถูกโหลด
    override func viewDidLoad() {
        super.viewDidLoad()
        fetchAndDisplayUserEmail() // ดึงและแสดงอีเมลผู้ใช้
        setupCollectionView() // ตั้งค่า Collection View
        setupViewModel() // ตั้งค่า ViewModel
        viewModel.fetchData() // ดึงข้อมูลจาก ViewModel
        fetchButtonLinks() // ดึงข้อมูลลิงก์ของปุ่ม
        
        // เพิ่มมุมโค้งให้กับ Collection View
        collectionView.layer.cornerRadius = 10
        collectionView.layer.masksToBounds = true
    }
    
    // MARK: - Fetch Button Links
    /// ดึงข้อมูลลิงก์ของปุ่มจาก Firestore
    private func fetchButtonLinks() {
        let db = Firestore.firestore()
        db.collection("HomepageButton").getDocuments { [weak self] snapshot, error in
            //snapshot ดคงข้อมูบจาก selectionต่างๆ มาเป็นresult
            guard let documents = snapshot?.documents, error == nil else {
                print("Error fetching button links: \(error?.localizedDescription ?? "Unknown error")") //ตัวแสดงerrorผ่านคอนโซล
                return
            }
            
            self?.buttonLinks = documents.compactMap {
                HomepageButtonDetails(from: $0.data()).link //$0 คือแต่ละอย่าง documents. เมื่อใช้ data() จะดึงข้อมูลในรูปแบบของ Dictionary<String, Any>.
            }
            
            // เติมลิงก์ให้ครบ 4 ปุ่ม หากมีข้อมูลไม่พอ
            while self?.buttonLinks.count ?? 0 < 4 {
                self?.buttonLinks.append("N/A")
            }
        }
    }
    
    // MARK: - Setup Methods
    /// ดึงและแสดงอีเมลของผู้ใช้ปัจจุบัน
    private func fetchAndDisplayUserEmail() {
        if let currentUser = Auth.auth().currentUser {
            let email = currentUser.email ?? "No Email Found"
            showNameLabel.text = email
        } else {
            showNameLabel.text = "No User Logged In"
        }
    }
    
    /// ตั้งค่า Collection View
    private func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        
        // ลงทะเบียน Cell แบบกำหนดเอง
        collectionView.register(
            UINib(nibName: CollectionViewCell.identifier, bundle: .main),
            forCellWithReuseIdentifier: CollectionViewCell.identifier
        )
        
        // ตั้งค่าการจัดวางของ Collection View
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 16 //ระยะห่างระหว่างบรรทัด
            layout.minimumInteritemSpacing = 16 //ระยะห่างระหว่างไอเทม
        }
    }
    
    /// ตั้งค่า ViewModel
    private func setupViewModel() {
        viewModel.onDataUpdate = { [weak self] in
            self?.updateUI()
        }
    }
    
    // MARK: - UI Updates
    /// อัปเดต UI เมื่อข้อมูลหรือหมวดหมู่เปลี่ยนแปลง
    private func updateUI() {
        switch selectedCategory {
        case 0://currentPlanetsตัวแปรแสดงดาว
            currentPlanets = viewModel.mostViewedPlanets
        case 1:
            currentPlanets = viewModel.nearbyPlanets
        case 2:
            currentPlanets = viewModel.latestPlanets
        default:
            currentPlanets = viewModel.mostViewedPlanets
        }
        
        collectionView.reloadData() // รีโหลดข้อมูลใน Collection View
    }
    
    
    // MARK: - Actions
    /// เมื่อเปลี่ยนหมวดหมู่ใน Segmented Control
    @IBAction func categoryChanged(_ sender: UISegmentedControl) {
        selectedCategory = sender.selectedSegmentIndex
        updateUI()
    }
    
    @IBAction func button1Selected(_ sender: Any) {
        openLink(index: 0)
    }
    
    @IBAction func button2Selected(_ sender: Any) {
        openLink(index: 1)
    }
    
    @IBAction func button3Selected(_ sender: Any) {
        openLink(index: 2)
    }
    
    @IBAction func button4Selected(_ sender: Any) {
        openLink(index: 3)
    }
    
    /// เปิดลิงก์จากลำดับปุ่ม
    private func openLink(index: Int) {
        guard index < buttonLinks.count, let url = URL(string: buttonLinks[index]), UIApplication.shared.canOpenURL(url) else {
            let alert = UIAlertController(
                title: "Invalid Link",
                message: "The link for this button is not available or valid.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
            return
        }
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
        //ถ้าการตรวจสอบลิงก์ผ่าน, จะทำการเปิด URL
    }
}



// MARK: - UICollectionViewDataSource
extension HomepageViewController: UICollectionViewDataSource {
    /// จำนวน Cell ที่จะแสดงใน Collection View
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return currentPlanets.count
    }
    
    /// สร้างและคืนค่า Cell สำหรับแต่ละ Item ใน Collection View
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CollectionViewCell.identifier,
            for: indexPath
        ) as? CollectionViewCell else {
            fatalError("Unable to dequeue CollectionViewCell")
        }
        
        let planet = currentPlanets[indexPath.item]
        cell.configure(with: planet)
        return cell
    }
}

// MARK: - UICollectionViewDelegate
extension HomepageViewController: UICollectionViewDelegate {
    /// เมื่อเลือก Item ใน Collection View
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedPlanet = currentPlanets[indexPath.item]
        let storyboard = UIStoryboard(name: "SpaceOverview", bundle: .main)
        guard let spaceOverviewVC = storyboard.instantiateViewController(withIdentifier: "SpaceOverview") as? SpaceOverviewViewController else {
            print("SpaceOverview not found")
            return
        }
        //ส่งข้อมูล จาก Homepage ไปยัง SpaceOverviewV และนำ SpaceOverviewไปแสดงผลในหน้าจอใหม่
        let overviewViewModel = SpaceOverviewViewModel(planet: selectedPlanet)
        spaceOverviewVC.viewModel = overviewViewModel
        navigationController?.pushViewController(spaceOverviewVC, animated: true)
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
//กำหนดรูปแบบการจัดวางไอเทมใน UICollectionView
extension HomepageViewController: UICollectionViewDelegateFlowLayout {
    /// กำหนดขนาดของแต่ละ Item ใน Collection View
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 260, height: 397)
    }
}
