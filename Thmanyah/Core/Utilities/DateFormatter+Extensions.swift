//
//  DateFormatter+Extensions.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

extension Date {
    func relativeString() -> String {
        let now = Date()
        let components = Calendar.current.dateComponents([.minute, .hour, .day, .weekOfYear], from: self, to: now)

        if let days = components.day, let weeks = components.weekOfYear {
            if days == 0 {
                if let hours = components.hour, hours > 0 {
                    return String(localized: "\(hours)h ago")
                }
                if let minutes = components.minute, minutes > 0 {
                    return String(localized: "\(minutes)m ago")
                }
                return String(localized: "now")
            }
            if days == 1 { return String(localized: "yesterday") }
            if days < 7 { return String(localized: "\(days)d ago") }
            if weeks < 4 { return String(localized: "\(weeks)w ago") }

            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM"
            return formatter.string(from: self)
        }

        return ""
    }

    static func from(isoString: String?) -> Date? {
        guard let dateString = isoString else { return nil }

        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        if let date = formatter.date(from: dateString) {
            return date
        }

        // Try without fractional seconds
        formatter.formatOptions = [.withInternetDateTime]
        return formatter.date(from: dateString)
    }
}

extension Int {
    func formattedDuration() -> String {
        let totalMinutes = self / 60
        let hours = totalMinutes / 60
        let minutes = totalMinutes % 60

        if hours > 0 {
            return String(localized: "\(hours)h \(minutes)m")
        }
        return String(localized: "\(minutes)m")
    }
}
