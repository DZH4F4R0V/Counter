//
//  ViewController.swift
//  Counter
//
//  Created by J_Eff on 21.01.2026.
//

import UIKit
import Foundation

class ViewController: UIViewController {
    
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var loggerTextView: UITextView!
    
    var buttonPressedCount = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        counterLabel.text = "Значение счётчика: \(buttonPressedCount)"

        loggerTextView.text = "История изменений:\n"
        loggerTextView.isScrollEnabled = true
        loggerTextView.isEditable = false
    }

    @IBAction func minusButton(_ sender: Any) {
        let currentDate = Date()
        let formatter = DateFormatter()
        
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        
        if buttonPressedCount > 0 {
            buttonPressedCount -= 1
            loggerTextView.text.append("\(formatter.string(from: currentDate)): значение изменено на -1\n")
            let bottom = NSRange(location: loggerTextView.text.count - 1, length: 1)
            loggerTextView.scrollRangeToVisible(bottom)
        } else {
            loggerTextView.text.append("\(formatter.string(from: currentDate)): попытка уменьшить значение счётчика ниже 0\n")
            let bottom = NSRange(location: loggerTextView.text.count - 1, length: 1)
            loggerTextView.scrollRangeToVisible(bottom)
        }
        counterLabel.text = "Значение счётчика: \(buttonPressedCount)"
    }
    @IBAction func plusButton(_ sender: Any) {
        let currentDate = Date()
        let formatter = DateFormatter()
        
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        
        buttonPressedCount += 1
        counterLabel.text = "Значение счётчика: \(buttonPressedCount)"
        loggerTextView.text.append("\(formatter.string(from: currentDate)): значение изменено на +1\n")
        let bottom = NSRange(location: loggerTextView.text.count - 1, length: 1)
        loggerTextView.scrollRangeToVisible(bottom)
    }
    @IBAction func resetButton(_ sender: Any) {
        let currentDate = Date()
        let formatter = DateFormatter()
        
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        
        buttonPressedCount = 0
        counterLabel.text = "Значение счётчика: \(buttonPressedCount)"
        loggerTextView.text.append("\(formatter.string(from: currentDate)): значение сброшено\n")
        let bottom = NSRange(location: loggerTextView.text.count - 1, length: 1)
        loggerTextView.scrollRangeToVisible(bottom)
    }

}

