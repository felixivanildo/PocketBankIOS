//
//  MissionModel.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 02/12/26.
//

import Foundation

enum MissionStatus: String {
    case pending = "Pendente"
    case suggestionPending = "Sugestão pendente"
    case awaitingApproval = "Aguardando aprovação"
    case approved = "Aprovada"
    case rejected = "Rejeitada"
}

enum MissionCategory: String, CaseIterable, Identifiable {
    case home = "Casa"
    case studies = "Estudos"
    case health = "Saúde"
    case other = "Outros"

    var id: String { rawValue }
}

enum MissionRecurrence: String, CaseIterable, Identifiable {
    case once = "Única"
    case daily = "Diária"
    case weekly = "Semanal"
    case monthly = "Mensal"

    var id: String { rawValue }
}

struct MissionModel: Identifiable {

    let id = UUID()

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
}
