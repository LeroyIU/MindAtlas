//
//  Message.swift
//  GovBot
//
//  Created by Leroy Osagie on 28.10.25.
//
import Foundation

struct Message: Hashable {
    let text: String
    let date: NSDate
    let author: Author
}
