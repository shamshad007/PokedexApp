//
//  UIColorExtension.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 08/10/25.
//

import Foundation
import UIKit

extension UIColor {
    
    convenience init?(hexString: String, alpha: CGFloat = 1.0) {
        // Trim whitespaces and newlines, and uppercase string
        var hex = hexString.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        // Remove '#' prefix if present
        if hex.hasPrefix("#") {
            hex.removeFirst()
        }
        
        // Must be exactly 6 characters (RRGGBB)
        guard hex.count == 6 else {
            return nil
        }
        
        // Scan hex value into UInt64 variable
        var rgbValue: UInt64 = 0
        let scanner = Scanner(string: hex)
        guard scanner.scanHexInt64(&rgbValue) else {
            return nil
        }
        
        // Extract RGB components
        let red = CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgbValue & 0x0000FF) / 255.0
        
        // Initialize UIColor
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
}
