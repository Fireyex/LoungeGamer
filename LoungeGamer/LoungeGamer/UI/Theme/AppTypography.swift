//
//  AppTypography.swift
//  LoungeGamer
//
//  Created by Alumno on 23/09/26.
//

import SwiftUI

public enum SyneToken {
    static let bold = "Syne-Bold"
    static let extraBold = "Syne-ExtraBold"
    static let medium = "Syne-Medium"
    static let regular = "Syne-Regular"
    static let semiBold = "Syne-SemiBold"
}

struct AppTypography {
    static let body: Font = .custom(SyneToken.regular, size: 16, relativeTo: .body)
    static let title: Font = .custom(SyneToken.bold, size: 45, relativeTo: .title)
    static let title2: Font = .custom(SyneToken.semiBold, size: 20, relativeTo: .title2)
    static let largeTitle: Font = .custom(SyneToken.extraBold, size: 30, relativeTo: .largeTitle)
    static let headline: Font = .custom(SyneToken.medium, size: 36, relativeTo: .headline)
    static let thin: Font = .custom(SyneToken.bold, size: 12, relativeTo: .headline)
}
