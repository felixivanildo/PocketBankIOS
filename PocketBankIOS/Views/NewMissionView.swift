//
//  NewMissionView.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 02/12/26.
//

import SwiftUI

struct NewMissionView: View {

    @Environment(\.dismiss) private var dismiss

    let viewModel: HomeViewModel

    @State private var form = MissionFormModel()

    private let icons = [
        "house",
        "book.fill",
        "heart.fill",
        "star.fill"
    ]

    var body: some View {

        ZStack(alignment: .top) {

            Constants.Colors.backGroundGreen
                .ignoresSafeArea()

            VStack(spacing: 0) {

                AppHeader(
                    subtitle: "Crie um desafio para seu filho"
                )

                ScrollView(showsIndicators: false) {

                    VStack(alignment: .leading, spacing: 20) {

                        formCard

                        createButton

                        Text("* Campos obrigatórios")
                            .font(.caption)
                            .foregroundStyle(
                                Constants.Colors.textGreenTitle
                            )
                    }
                    .padding(20)
                }
                .scrollDismissesKeyboard(.interactively)
            }
        }
        .foregroundStyle(Constants.Colors.textGreenDark)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.visible, for: .navigationBar)
        .toolbarBackground(
            Constants.Colors.calmGreen,
            for: .navigationBar
        )
        .toolbarBackgroundVisibility(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text(Constants.Strings.novaMissaoTitulo)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .sharedBackgroundVisibility(.hidden)
        }
    }
}

// MARK: - Formulário

private extension NewMissionView {

    var formCard: some View {

        VStack(alignment: .leading, spacing: 20) {

            inputField(
                title: "Título *",
                placeholder: "Arrumar o quarto",
                text: $form.title
            )

            VStack(alignment: .leading, spacing: 8) {

                fieldLabel("Descrição *")

                TextField(
                    "Guardar brinquedos e arrumar a cama",
                    text: $form.description,
                    axis: .vertical
                )
                .lineLimit(3...5)
                .padding(14)
                .background(Constants.Colors.backGroundGreen)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            VStack(alignment: .leading, spacing: 8) {

                fieldLabel("Criança *")

                Text(form.childName)
                    .foregroundStyle(Constants.Colors.textGreenTitle)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(14)
                    .background(Constants.Colors.backGroundGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            inputField(
                title: "Recompensa virtual (R$) *",
                placeholder: "5,00",
                text: $form.reward
            )
            .keyboardType(.decimalPad)

            dateSection

            categorySection

            recurrenceSection

            iconSection
        }
        .padding(20)
        .background(.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: Constants.Layout.cardCornerRadius
            )
        )
    }

    func fieldLabel(_ title: String) -> some View {

        Text(title)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(Constants.Colors.textGreenDark)
    }

    func inputField(
        title: String,
        placeholder: String,
        text: Binding<String>
    ) -> some View {

        VStack(alignment: .leading, spacing: 8) {

            fieldLabel(title)

            TextField(placeholder, text: text)
                .foregroundStyle(Constants.Colors.textGreenDark)
                .padding(14)
                .background(Constants.Colors.backGroundGreen)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

// MARK: - Datas

private extension NewMissionView {

    var dateSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {

                fieldLabel("Início *")

                Spacer()

                DatePicker(
                    "Início",
                    selection: $form.startDate,
                    displayedComponents: .date
                )
                .labelsHidden()
            }

            Divider()

            HStack {

                fieldLabel("Data limite *")

                Spacer()

                DatePicker(
                    "Data limite",
                    selection: $form.endDate,
                    in: form.startDate...,
                    displayedComponents: .date
                )
                .labelsHidden()
            }
        }
        .environment(\.locale, Locale(identifier: "pt_BR"))
        .tint(Constants.Colors.calmGreen)
        .onChange(of: form.startDate) { _, newValue in

            if form.endDate < newValue {
                form.endDate = newValue
            }
        }
    }
}

// MARK: - Categoria e recorrência

private extension NewMissionView {

    var categorySection: some View {

        VStack(alignment: .leading, spacing: 8) {

            fieldLabel("Categoria")

            Picker("Categoria", selection: $form.category) {

                ForEach(MissionCategory.allCases) { category in

                    Text(category.rawValue)
                        .tag(category)
                }
            }
            .pickerStyle(.menu)
            .tint(Constants.Colors.textGreenDark)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(8)
            .background(Constants.Colors.backGroundGreen)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    var recurrenceSection: some View {

        VStack(alignment: .leading, spacing: 8) {

            fieldLabel("Recorrência")

            Picker("Recorrência", selection: $form.recurrence) {

                ForEach(MissionRecurrence.allCases) { recurrence in

                    Text(recurrence.rawValue)
                        .tag(recurrence)
                }
            }
            .pickerStyle(.menu)
            .tint(Constants.Colors.textGreenDark)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(8)
            .background(Constants.Colors.backGroundGreen)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

// MARK: - Ícones

private extension NewMissionView {

    var iconSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            fieldLabel("Ícone")

            HStack(spacing: 12) {

                ForEach(icons, id: \.self) { icon in

                    Button {

                        withAnimation(.easeInOut) {
                            form.icon = icon
                        }

                    } label: {

                        Image(systemName: icon)
                            .font(.system(size: 22))
                            .foregroundStyle(
                                form.icon == icon
                                    ? .white
                                    : Constants.Colors.calmGreen
                            )
                            .frame(width: 50, height: 50)
                            .background(
                                form.icon == icon
                                    ? Constants.Colors.calmGreen
                                    : Constants.Colors.calmGreenLight
                            )
                            .clipShape(
                                RoundedRectangle(cornerRadius: 14)
                            )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(icon)
                    .accessibilityAddTraits(
                        form.icon == icon ? .isSelected : []
                    )
                }
            }
        }
    }
}

// MARK: - Cadastro

private extension NewMissionView {

    var createButton: some View {

        Button {

            viewModel.addMission(form)

            dismiss()

        } label: {

            Text("Criar missão")
                .font(.headline)
                .foregroundStyle(
                    form.isValid
                        ? Constants.Colors.textGreenDark
                        : Constants.Colors.textGreenTitle
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    form.isValid
                        ? Constants.Colors.backGroundYellow
                        : Color.gray.opacity(0.2)
                )
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(!form.isValid)
    }
}

#Preview {
    NavigationStack {
        NewMissionView(viewModel: HomeViewModel())
    }
    .preferredColorScheme(.light)
}
