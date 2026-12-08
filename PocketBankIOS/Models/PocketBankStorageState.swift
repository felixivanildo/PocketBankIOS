import Foundation

struct PocketBankStorageState: Codable {
    var home: HomeModel
    var missions: [MissionModel]
    var rewards: [RewardModel]
    var bingoChallenges: [BingoItem]
    var movements: [BalanceMovimentationModel]
    var investments: [InvestmentRecordModel]
}

protocol PocketBankStorageProtocol {
    func load() -> PocketBankStorageState?
    func save(_ state: PocketBankStorageState) throws
}

struct UserDefaultsPocketBankStorage: PocketBankStorageProtocol {
    private let defaults: UserDefaults
    private let storageKey = "pocketbank.appState"
    private let legacyBalanceStorageKey = "pocketbank.balanceStorage"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func load() -> PocketBankStorageState? {
        guard let data = defaults.data(forKey: storageKey)
            ?? defaults.data(forKey: legacyBalanceStorageKey) else {
            return nil
        }

        do {
            return try JSONDecoder().decode(PocketBankStorageState.self, from: data)
        } catch let currentFormatError {
            do {
                let legacyState = try JSONDecoder().decode(
                    LegacyBalanceStorageState.self,
                    from: data
                )
                var home = HomeModel()
                home.availableBalance = legacyState.availableBalance
                return PocketBankStorageState(
                    home: home,
                    missions: [],
                    rewards: [],
                    bingoChallenges: [],
                    movements: legacyState.movements,
                    investments: []
                )
            } catch {
                NSLog(
                    "Falha ao carregar dados locais: %@; formato legado: %@",
                    String(describing: currentFormatError),
                    String(describing: error)
                )
                return nil
            }
        }
    }

    func save(_ state: PocketBankStorageState) throws {
        let data = try JSONEncoder().encode(state)
        defaults.set(data, forKey: storageKey)
    }
}

private struct LegacyBalanceStorageState: Codable {
    let availableBalance: Decimal
    let movements: [BalanceMovimentationModel]
}
