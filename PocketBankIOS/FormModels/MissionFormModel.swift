//
//  MissionFormModel.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 02/12/26.
//

import Foundation

struct MissionFormModel {

    var title = ""
    var description = ""
    var childName = "Lucas"
    var reward = ""

    var startDate = Date.now

    var endDate = Calendar.current.date(
        byAdding: .day,
        value: 7,
        to: .now
    ) ?? .now

    var category: MissionCategory = .home
    var recurrence: MissionRecurrence = .once
    var icon = "house"

    var rewardValue: Decimal? {
        Decimal(
            string: reward.replacingOccurrences(of: ",", with: "."),
            locale: Locale(identifier: "en_US_POSIX")
        )
    }

    var isValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        && !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        && !childName.isEmpty
        && (rewardValue ?? 0) > 0
        && endDate >= startDate
    }

    func toModel() -> MissionModel {
        MissionModel(
            title: title,
            description: description,
            childName: childName,
            reward: rewardValue ?? 0,
            startDate: startDate,
            endDate: endDate,
            category: category,
            recurrence: recurrence,
            icon: icon
        )
    }
}
