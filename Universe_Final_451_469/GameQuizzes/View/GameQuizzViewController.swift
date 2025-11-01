import UIKit

class GameQuizzViewController: UIViewController {
   
    
    // MARK: - Static Initializer
        /// ฟังก์ชันสำหรับสร้าง ViewController จาก Storyboard
    public static func initStoryboard() -> GameQuizzViewController? {
        let storyboard = UIStoryboard(name: "GameQuizzView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "GameQuizzView") as? GameQuizzViewController
    }
    // MARK: - Outlets
        /// เชื่อมต่อ UI กับ Storyboard
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var choiceButton1: UIButton!
    @IBOutlet weak var choiceButton2: UIButton!
    @IBOutlet weak var choiceButton3: UIButton!
    @IBOutlet weak var choiceButton4: UIButton!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var questionNumberLabel: UILabel! // Label for question number
    
    /// ส่วนที่เกี่ยวข้องกับหน้าผลลัพธ์
    @IBOutlet weak var nextButton: UIButton! // ปุ่มสำหรับไปยังคำถามถัดไป
    @IBOutlet weak var resultView: UIView! // View สำหรับแสดงหน้าผลลัพธ์
    @IBOutlet weak var finalScoreLabel: UILabel! // Label สำหรับแสดงคะแนนรวม
    @IBOutlet weak var tryAgainButton: UIButton! // ปุ่มสำหรับเริ่มเกมใหม่
    @IBOutlet weak var backButton: UIButton! // ปุ่มสำหรับกลับไปยังหน้าก่อนหน้า

    // MARK: - Properties
        /// ViewModel สำหรับจัดการข้อมูลของเกม
        private let viewModel = QuizViewModel()
        /// ปุ่มที่ถูกเลือกในคำถามปัจจุบัน
        private var selectedButton: UIButton?

    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // ตั้งค่ารูปร่าง Label ลำดับคำถาม
        questionNumberLabel.layer.cornerRadius = 10
        questionNumberLabel.layer.masksToBounds = true
        
        // เพิ่มปุ่ม Back ใน Navigation Bar
        let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .semibold, scale: .large)
        let backButton = UIBarButtonItem(image: UIImage(systemName: "chevron.backward.circle", withConfiguration: config), style: .plain, target: self, action: #selector(backTapped))
        backButton.tintColor = .black // สีปุ่ม Back
        navigationItem.leftBarButtonItem = backButton
        
        // ดึงคำถามจาก Firebase
        viewModel.fetchQuestions { [weak self] in
            DispatchQueue.main.async {
                self?.viewModel.resetQuiz()
                self?.loadNextQuestion()
                
                
            }
        }
        
        // ซ่อน View ผลลัพธ์และปุ่ม Next ตอนเริ่มต้น
        resultView.isHidden = true
        nextButton.isHidden = true
    }

    // MARK: - UI Update Methods
        /// โหลดคำถามถัดไปและอัปเดต UI
    private func loadNextQuestion() {
        if viewModel.isQuizFinished {
            showResultPage()
            return
        }

        guard let currentQuestion = viewModel.currentQuestion else { return }

        // ตั้งค่าคำถามและตัวเลือกคำตอบ
        questionLabel.text = currentQuestion.questionText
        let choices = currentQuestion.choices
        choiceButton1.setTitle(choices[0], for: .normal)
        choiceButton2.setTitle(choices[1], for: .normal)
        choiceButton3.setTitle(choices[2], for: .normal)
        choiceButton4.setTitle(choices[3], for: .normal)

        // อัปเดตคะแนนและลำดับคำถาม
        scoreLabel.text = "Score: \(viewModel.score)"
        questionNumberLabel.text = "Question \(viewModel.currentQuestionIndex + 1) of \(viewModel.totalQuestions)"

        // รีเซ็ตสถานะปุ่มตัวเลือก
        [choiceButton1, choiceButton2, choiceButton3, choiceButton4].forEach {
            $0?.backgroundColor = .white
            $0?.isEnabled = true
            $0?.isHidden = false
        }
        selectedButton = nil

        // ซ่อนปุ่ม Next จนกว่าจะเลือกคำตอบ
        nextButton.isHidden = true
    }

    // MARK: - Action Methods
       /// ฟังก์ชันเมื่อเลือกคำตอบ
    @IBAction func answerButtonTapped(_ sender: UIButton) {
        guard let selectedAnswer = sender.title(for: .normal) else { return }
        selectedButton = sender

        // ปิดการใช้งานปุ่มตัวเลือกทั้งหมด
        [choiceButton1, choiceButton2, choiceButton3, choiceButton4].forEach { $0?.isEnabled = false }
        // ตรวจสอบคำตอบและเปลี่ยนสีปุ่ม
        if viewModel.checkAnswer(selectedAnswer: selectedAnswer) {
            sender.backgroundColor = .systemGreen
            print("Correct answer!")
        } else {
            sender.backgroundColor = .systemRed
            print("Wrong answer!")
        }
        
        // แสดงปุ่ม Next
        nextButton.isHidden = false
    }

    //ฟังก์ชันสำหรับปุ่ม Next
    @IBAction func nextButtonTapped(_ sender: UIButton) {
        viewModel.nextQuestion()
        loadNextQuestion()
    }

    // ฟังก์ชันสำหรับแสดงหน้าผลลัพธ์
    private func showResultPage() {
        resultView.isHidden = false
        questionLabel.isHidden = true
        [choiceButton1, choiceButton2, choiceButton3, choiceButton4, nextButton].forEach { $0?.isHidden = true }

        // แสดงคะแนนรวม
        finalScoreLabel.text = "Final Score: \(viewModel.score)/\(viewModel.totalQuestions)"
    }

    //ฟังก์ชันสำหรับปุ่ม Try Again
    @IBAction func tryAgainTapped(_ sender: UIButton) {
        resultView.isHidden = true
        questionLabel.isHidden = false
        viewModel.resetQuiz()
        loadNextQuestion()
    }

    // ฟังก์ชันสำหรับปุ่ม Back
    @IBAction func backTapped(_ sender: UIButton) {
        // Navigate back to the previous screen
        navigationController?.popViewController(animated: true)
    }
}
