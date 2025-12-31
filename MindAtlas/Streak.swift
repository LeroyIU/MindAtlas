//
//  Streak.swift
//  LifeLog
//
//  Created by Leroy Osagie on 14.12.25.
//

enum Streaks: Int {
    case zero = 0
    case one = 1
    case beginner = 3
    case week = 7
    case twoweeks = 14
    case threeweeks = 21
    case month = 30
    case stable = 60
    case lifestyle = 90
    case identity = 180
    case habit = 365
    case lifetime = 1000
    
    func getDescription() -> String {
        switch self {
        case .zero:
            return "No streak"
        case .one:
            return "First step"
        case .beginner:
            return "Beginner"
        case .week:
            return "Repeated"
        case .twoweeks:
            return "Established"
        case .threeweeks:
            return "Consistent"
        case .month:
            return "First month"
        case .stable:
            return "Stable"
        case .lifestyle:
            return "Lifestyle"
        case .identity:
            return "Identity"
        case .habit:
            return "Habit"
        case .lifetime:
            return "Lifetime"
        }
    }
    
}
