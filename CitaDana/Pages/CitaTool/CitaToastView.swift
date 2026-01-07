//
//  CitaToastView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/20.
//

import UIKit


@objcMembers class ToastView: UIView {
    
    static let share = ToastView()
    
    let label: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 15)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    
    func show(message: String) {
        show(message: message, duration: 2.5)
    }
    
    func showWindow(message: String) {
        showWindow(message: message, duration: 2.5)
    }
    
    func show(message: String, duration: TimeInterval = 2.5) {
        show(message: message, in: CitaDanaTool.currentTopViewController().view, duration: 3.0)
        
    }
    
    func showWindow(message: String, duration: TimeInterval = 2.5) {
        
        if let window = UIApplication.shared.keyWindow {
            show(message: message, in: window, duration: 3.0)

        }
        
        
    }
    
     func show(message: String, in view: UIView, duration: TimeInterval = 2.5) {

         backgroundColor = UIColor.black.withAlphaComponent(0.8)
        layer.cornerRadius = 8
        clipsToBounds = true
       
         label.text = message

        addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            label.topAnchor.constraint(equalTo: self.topAnchor, constant: 12),
            label.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -12)
        ])
         self.alpha = 0
        view.addSubview(self)
         self.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            self.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            self.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor, constant: 0),
            self.widthAnchor.constraint(lessThanOrEqualToConstant: 300)
        ])
        UIView.animate(withDuration: 0.3, animations: {
            self.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: duration, options: [], animations: {
                self.alpha = 0
            }) { _ in
                self.removeFromSuperview()
            }
        }
    }
}
