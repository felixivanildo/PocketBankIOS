//
//  MissionModel.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 02/12/26.
//

import Foundation

enum MissionStatus: String, Codable {
    case pending = "Pendente"
    case suggestionPending = "Sugestão pendente"
    case awaitingApproval = "Aguardando aprovação"
    case approved = "Aprovada"
    case rejected = "Rejeitada"
}

enum MissionCategory: String, CaseIterable, Identifiable, Codable {
    case home = "Casa"
    case studies = "Estudos"
    case health = "Saúde"
    case other = "Outros"

    var id: String { rawValue }
}

enum MissionRecurrence: String, CaseIterable, Identifiable, Codable {
    case once = "Única"
    case daily = "Diária"
    case weekly = "Semanal"
    case monthly = "Mensal"

    var id: String { rawValue }
}

struct MissionModel: Identifiable, Codable {

    let id: UUID

    var title: String
    var description: String
    var childName: String = "Lucas"
    var reward: Decimal
    var createdByChild: Bool = false

    var startDate: Date = .now
    var endDate: Date = .now

    var category: MissionCategory = .home
    var recurrence: MissionRecurrence = .once

    var icon: String = "house"
    var status: MissionStatus = .pending

    var submissionMessage: String? = nil
    var rejectionReason: String? = nil
    var approvedAt: Date? = nil

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        childName: String = "Lucas",
        reward: Decimal,
        createdByChild: Bool = false,
        startDate: Date = .now,
        endDate: Date = .now,
        category: MissionCategory = .home,
        recurrence: MissionRecurrence = .once,
        icon: String = "house",
        status: MissionStatus = .pending,
        submissionMessage: String? = nil,
        rejectionReason: String? = nil,
        approvedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.childName = childName
        self.reward = reward
        self.createdByChild = createdByChild
        self.startDate = startDate
        self.endDate = endDate
        self.category = category
        self.recurrence = recurrence
        self.icon = icon
        self.status = status
        self.submissionMessage = submissionMessage
        self.rejectionReason = rejectionReason
        self.approvedAt = approvedAt
    }
}
