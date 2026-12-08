//
//  HomeModel.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import Foundation

enum UserProfile: String, CaseIterable, Identifiable {

    case child
    case parent

    var id: String { rawValue }

    var name: String {
        switch self {
        case .child: return "Lucas"
        case .parent: return "Marcos"
        }
    }

    var role: String {
        switch self {
        case .child: return "Filho"
        case .parent: return "Pai"
        }
    }

    var icon: String {
        switch self {
        case .child: return "person"
        case .parent: return "person.2"
        }
    }

    var subtitle: String {
        switch self {
        case .child:
            return Constants.Strings.homeFilhoSubTitulo

        case .parent:
            return Constants.Strings.homePaisSubTitulo
        }
    }
}

struct HomeModel {

    var availableBalance: Decimal = 125.00
    var savingsBalance: Decimal = 45.00

    var pendingMissions = 3

    var completedChallenges = 0
    var totalChallenges = 9

    var reward = "noite de cinema"

    var progress: Double {
        guard totalChallenges > 0 else { return 0 }

        return min(
            1,
            max(0, Double(completedChallenges) /
                Double(totalChallenges))
        )
    }
}
