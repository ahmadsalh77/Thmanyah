//
//  SecurityManager.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import UIKit

final class SecurityManager {
    static let shared = SecurityManager()
    private init() {}

    func isDeviceCompromised() -> Bool {
        #if targetEnvironment(simulator)
        return false
        #else
        return checkForJailbreak()
        #endif
    }

    private func checkForJailbreak() -> Bool {
        // Check 1: Suspicious files
        let suspiciousFiles = [
            "/Applications/Cydia.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/etc/apt",
            "/private/var/lib/apt/",
            "/usr/bin/ssh",
            "/private/var/lib/cydia",
            "/var/lib/cydia",
            "/usr/libexec/sftp-server",
            "/Applications/blackra1n.app",
            "/Applications/FakeCarrier.app",
            "/Applications/Icy.app",
            "/Applications/IntelliScreen.app",
            "/Applications/SBSettings.app"
        ]

        for path in suspiciousFiles {
            if FileManager.default.fileExists(atPath: path) {
                return true
            }
        }

        // Check 2: URL Schemes
        if let url = URL(string: "cydia://package/com.example.package"),
           UIApplication.shared.canOpenURL(url) {
            return true
        }

        // Check 3: Write to system directories
        let testPath = "/private/jailbreak_test.txt"
        do {
            try "test".write(toFile: testPath, atomically: true, encoding: .utf8)
            try FileManager.default.removeItem(atPath: testPath)
            return true
        } catch {
            // Expected to fail on non-jailbroken device
        }

        // Check 4: Sandbox violation
        do {
            try "test".write(toFile: "/private/test_jb.txt", atomically: true, encoding: .utf8)
            return true
        } catch {
            // Expected to fail
        }

        return false
    }
}
