//
//  ViewController.swift
//  Counter advanced
//
//  Created by Дмитрий Пахомов on 18.10.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var imageCount: UILabel!
    
    @IBOutlet weak var imageChangeLog: UILabel!
    private var count: Int = 0
    let dateFormatter = DateFormatter()
    

    
    @IBAction func minusButton(_ sender: Any) {
        let formattedDate = dateFormatter.string(from: Date())
        if count <= 0 {
            imageCount.text = "Значение счётчика:0"
            appendToLog("\(formattedDate) попытка уменьшить значение счётчика ниже 0")
        } else {
            count -= 1
            appendToLog("\(formattedDate) Значение изменено на -1")
        }
        updateImageCount()
    }
    @IBAction func plusButton(_ sender: Any) {
        let formattedDate = dateFormatter.string(from: Date())
        count += 1
        updateImageCount()
        appendToLog("\(formattedDate) Значение изменено на +1")
    }
    @IBAction func resetButton(_ sender: Any) {
        let formattedDate = dateFormatter.string(from: Date())
        imageCount.text = "Значение счётчика:0"
        appendToLog("\(formattedDate) Значение счётчика сброшено")
        count = 0
    }
    
    private func updateImageCount() {
        imageCount.text = "Значение счётчика:\(count)"
    }
    
    private func updateImageChangeLog() {
        
    }
    
    private func appendToLog(_ message: String) {
        if let currentLog = imageChangeLog.text {
            imageChangeLog.text = "\(currentLog)\n\(message)"
        } else {
            imageChangeLog.text = message
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        dateFormatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        // Do any additional setup after loading the view.
    }


}
