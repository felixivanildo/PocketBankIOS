//
//  SelicService.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import Foundation

// MARK: - Errors

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case emptyData
    case decodingError(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL inválida."
        case .invalidResponse:
            return "Resposta inválida do servidor do Banco Central."
        case .emptyData:
            return "Nenhum dado de taxa Selic encontrado."
        case .decodingError(let error):
            return "Erro ao decodificar os dados: \(error.localizedDescription)"
        }
    }
}

// MARK: - Protocol

protocol SelicServiceProtocol {
    func fetchLatestSelic() async throws -> SelicRateModel
}

// MARK: - Implementation

final class SelicService: SelicServiceProtocol {
    
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchLatestSelic() async throws -> SelicRateModel {
        guard let url = URL(string: Constants.API.bacenSelicURL) else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }

        do {
            let decoded = try JSONDecoder().decode(SelicResponse.self, from: data)
            guard let latestRate = decoded.conteudo.first else {
                throw NetworkError.emptyData
            }
            return latestRate
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}

protocol CdiServiceProtocol {
    func fetchLatestCdi() async throws -> BacenRateModel
}

final class CdiService: CdiServiceProtocol {
    
    private let seriesCode: String
    private let session: URLSession

    init(
        seriesCode: String = Constants.API.bacenCdiSeriesCode,
        session: URLSession = .shared
    ) {
        self.seriesCode = seriesCode
        self.session = session
    }

    func fetchLatestCdi() async throws -> BacenRateModel {
        let endpoint =
            "\(Constants.API.bacenCdiBaseURL)/\(seriesCode)/\(Constants.API.bacenCdiLatestDataPath)"

        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decodedList = try JSONDecoder().decode([BacenRateModel].self, from: data)
        
        guard let latestCdi = decodedList.first,
              let valorDiario = Double(latestCdi.valor.replacingOccurrences(of: ",", with: ".")) else {
            throw URLError(.cannotParseResponse)
        }

        let taxaDiariaDecimal = valorDiario / 100.0
        let taxaAnual = (pow(1.0 + taxaDiariaDecimal, 252.0) - 1.0) * 100.0

        // Retorna o objeto CdiRateModel (e não apenas a String)
        return BacenRateModel(
            data: latestCdi.data,
            valor: String(format: "%.2f", taxaAnual)
        )
    }

}
