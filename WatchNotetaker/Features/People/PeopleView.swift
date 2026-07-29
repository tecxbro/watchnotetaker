import SwiftUI

struct PeopleView: View {
    let people: [PersonSummary]

    var body: some View {
        ZStack {
            WatchColors.ink
                .ignoresSafeArea()

            if people.isEmpty {
                EmptyStateView(
                    title: "No people yet",
                    message: "People from today’s conversations will appear here.",
                    systemImage: "person.fill",
                    onInk: true
                )
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: WatchSpacing.sm) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("People today")
                                .font(WatchTypography.title(20, weight: .semibold))
                                .foregroundStyle(WatchColors.cream)
                            Text("\(people.count) conversations")
                                .font(WatchTypography.caption(12, weight: .regular))
                                .foregroundStyle(WatchColors.contentSecondaryOnInk)
                        }

                        ForEach(people) { person in
                            PersonRow(person: person)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, WatchSpacing.xs)
                }
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("People today")
    }
}

struct PersonRow: View {
    let person: PersonSummary

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(person.avatarColorToken.color)
                    .frame(width: 32, height: 32)
                Text(person.initial)
                    .font(WatchTypography.caption(13, weight: .semibold))
                    .foregroundStyle(WatchColors.ink)
            }
            .accessibilityHidden(true)

            Text(person.name)
                .font(WatchTypography.body(15, weight: .medium))
                .foregroundStyle(WatchColors.cream)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 8)
        .background {
            RoundedRectangle(cornerRadius: 19, style: .continuous)
                .fill(WatchColors.darkCard)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(person.kind == .unknown ? "Unknown person" : person.name)
    }
}
