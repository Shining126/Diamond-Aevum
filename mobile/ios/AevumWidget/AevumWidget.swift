import SwiftUI
import WidgetKit

/// What the app has prepared (`HomeWidgetService` in Dart).
private struct Snapshot: Decodable {
  struct Day: Decodable {
    let d: String
    let amount: String
    let negative: Bool
    let income: String
    let expense: String
    let period: String
    let progress: Double
    let payday: String
    let upcoming: String
  }

  let title: String
  let about: String
  let stale: String
  let add: String
  let colors: [String: [String: String]]
  let days: [Day]

  static func load() -> Snapshot? {
    WidgetStore.load().data.flatMap { try? JSONDecoder().decode(Snapshot.self, from: $0) }
  }
}

struct AvailabilityEntry: TimelineEntry {
  let date: Date
  var title = "Diamond Aevum"
  var add = "+"
  var amount = "–"
  var negative = false
  var income = ""
  var expense = ""
  var period = ""
  /// From 0 to 1; nil when there is nothing to show.
  var progress: Double?
  var payday = ""
  var upcoming = ""
  /// Theme chosen in the app, for the phone in light and in dark mode.
  var colors: [String: [String: String]] = [:]
}

/// One entry for each day, so the widget is right even if the app stays closed.
struct AvailabilityProvider: TimelineProvider {
  private static let dayFormat: DateFormatter = {
    let format = DateFormatter()
    format.locale = Locale(identifier: "en_US_POSIX")
    format.calendar = Calendar(identifier: .gregorian)
    format.dateFormat = "yyyy-MM-dd"
    return format
  }()

  func placeholder(in context: Context) -> AvailabilityEntry {
    AvailabilityEntry(date: Date(), amount: "850 €", progress: 0.5)
  }

  func getSnapshot(in context: Context, completion: @escaping (AvailabilityEntry) -> Void) {
    completion(entries().first ?? placeholder(in: context))
  }

  func getTimeline(
    in context: Context, completion: @escaping (Timeline<AvailabilityEntry>) -> Void
  ) {
    // The app asks for a new timeline whenever something changes.
    completion(Timeline(entries: entries(), policy: .never))
  }

  private func entries() -> [AvailabilityEntry] {
    let now = Date()
    let today = Calendar.current.startOfDay(for: now)
    guard let data = Snapshot.load() else {
      // The number tells why: -25300 nothing written yet, -34018 no shared group.
      let status = WidgetStore.load().status
      return [AvailabilityEntry(date: now, payday: "Open the app (\(status))")]
    }
    func stale(_ date: Date) -> AvailabilityEntry {
      AvailabilityEntry(
        date: date, title: data.title, add: data.add, payday: data.stale, colors: data.colors)
    }

    var result: [AvailabilityEntry] = []
    for day in data.days {
      guard let start = Self.dayFormat.date(from: day.d), start >= today else { continue }
      result.append(
        AvailabilityEntry(
          date: max(start, now), title: data.title, add: data.add, amount: day.amount,
          negative: day.negative, income: day.income, expense: day.expense, period: day.period,
          progress: day.progress / 100, payday: day.payday, upcoming: day.upcoming,
          colors: data.colors))
    }
    guard let last = result.last, result[0].date <= now else { return [stale(now)] + result }
    let after = Calendar.current.date(byAdding: .day, value: 1, to: last.date) ?? last.date
    return result + [stale(Calendar.current.startOfDay(for: after))]
  }
}

/// The colours of an entry in the current mode of the phone.
private struct Palette {
  let values: [String: String]

  init(_ entry: AvailabilityEntry, _ scheme: ColorScheme) {
    values = entry.colors[scheme == .dark ? "dark" : "light"] ?? [:]
  }

  /// `#aarrggbb`, or the system's colour when the app has not written it yet.
  func color(_ name: String, _ fallback: Color) -> Color {
    guard let text = values[name], text.count == 9,
      let bits = UInt32(text.dropFirst(), radix: 16)
    else { return fallback }
    return Color(
      .sRGB, red: Double(bits >> 16 & 0xFF) / 255, green: Double(bits >> 8 & 0xFF) / 255,
      blue: Double(bits & 0xFF) / 255, opacity: Double(bits >> 24 & 0xFF) / 255)
  }

  var surface: Color { color("surface", Color(.systemBackground)) }
  var text: Color { color("text", .primary) }
  var soft: Color { color("soft", .secondary) }
  var track: Color { color("track", Color(.systemGray5)) }
  var accent: Color { color("accent", .primary) }
  var onAccent: Color { color("onAccent", Color(.systemBackground)) }
  var income: Color { color("income", .green) }
  var expense: Color { color("expense", .red) }
}

/// Background and margins, which changed with iOS 17.
private struct Surface: ViewModifier {
  let color: Color

  func body(content: Content) -> some View {
    let full = content.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    if #available(iOSApplicationExtension 17.0, *) {
      full.containerBackground(for: .widget) { color }
    } else {
      full.padding().background(color)
    }
  }
}

private struct AmountText: View {
  let entry: AvailabilityEntry
  let palette: Palette

  var body: some View {
    Text(entry.amount)
      .font(.system(size: 28, weight: .semibold))
      .monospacedDigit()
      .foregroundColor(entry.negative ? palette.expense : palette.text)
      .lineLimit(1)
      .minimumScaleFactor(0.45)
  }
}

private struct ProgressLine: View {
  let value: Double
  let palette: Palette

  var body: some View {
    GeometryReader { space in
      ZStack(alignment: .leading) {
        Capsule().fill(palette.track)
        Capsule().fill(palette.accent)
          .frame(width: space.size.width * min(max(value, 0), 1))
      }
    }
    .frame(height: 6)
  }
}

/// Small: what is left and how far payday is. Medium: also the period, the
/// income and the expenses.
struct AvailabilityView: View {
  @Environment(\.colorScheme) private var scheme
  @Environment(\.widgetFamily) private var family
  let entry: AvailabilityEntry

  var body: some View {
    let palette = Palette(entry, scheme)
    let wide = family != .systemSmall
    VStack(alignment: .leading, spacing: 3) {
      HStack {
        Text(entry.title)
        if wide {
          Spacer()
          Text(entry.period)
        }
      }
      .font(.footnote)
      .foregroundColor(palette.soft)
      .lineLimit(1)
      AmountText(entry: entry, palette: palette)
      Spacer(minLength: 0)
      if wide, !entry.income.isEmpty {
        HStack(spacing: 16) {
          Text(entry.income).foregroundColor(palette.income)
          Text(entry.expense).foregroundColor(palette.expense)
        }
        .font(.footnote)
        .lineLimit(1)
        .padding(.bottom, 4)
      }
      if let progress = entry.progress {
        ProgressLine(value: progress, palette: palette).padding(.bottom, 4)
      }
      if wide {
        HStack {
          Text(entry.payday)
          Spacer()
          Text(entry.upcoming)
        }
        .modifier(Detail(color: palette.soft))
      } else {
        Text(entry.payday).modifier(Detail(color: palette.soft))
        if !entry.upcoming.isEmpty {
          Text(entry.upcoming).modifier(Detail(color: palette.soft))
        }
      }
    }
    .modifier(Surface(color: palette.surface))
  }
}

private struct Detail: ViewModifier {
  let color: Color

  func body(content: Content) -> some View {
    content.font(.caption).foregroundColor(color).lineLimit(1).minimumScaleFactor(0.75)
  }
}

/// What is left, and a button for a new transaction. iOS gives a small widget a
/// single link, so all of it opens the form.
struct AddView: View {
  @Environment(\.colorScheme) private var scheme
  let entry: AvailabilityEntry

  var body: some View {
    let palette = Palette(entry, scheme)
    VStack(alignment: .leading, spacing: 3) {
      Text(entry.title).font(.footnote).foregroundColor(palette.soft).lineLimit(1)
      AmountText(entry: entry, palette: palette)
      Text(entry.payday).modifier(Detail(color: palette.soft))
      Spacer(minLength: 0)
      HStack(spacing: 6) {
        Image(systemName: "plus")
        Text(entry.add).lineLimit(1).minimumScaleFactor(0.7)
      }
      .font(.footnote.weight(.semibold))
      .foregroundColor(palette.onAccent)
      .frame(maxWidth: .infinity, minHeight: 34)
      .background(Capsule().fill(palette.accent))
    }
    .modifier(Surface(color: palette.surface))
    .widgetURL(URL(string: "diamondaevum://add"))
  }
}

struct AvailabilityWidget: Widget {
  var body: some WidgetConfiguration {
    let data = Snapshot.load()
    return StaticConfiguration(kind: "AevumWidget", provider: AvailabilityProvider()) {
      AvailabilityView(entry: $0)
    }
    .configurationDisplayName(data?.title ?? "Diamond Aevum")
    .description(data?.about ?? "What you have left until the next payday")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

struct AddWidget: Widget {
  var body: some WidgetConfiguration {
    let data = Snapshot.load()
    return StaticConfiguration(kind: "AevumAddWidget", provider: AvailabilityProvider()) {
      AddView(entry: $0)
    }
    .configurationDisplayName(data?.add ?? "Diamond Aevum")
    .description(data?.about ?? "What you have left until the next payday")
    .supportedFamilies([.systemSmall])
  }
}

@main
struct AevumWidgets: WidgetBundle {
  var body: some Widget {
    AvailabilityWidget()
    AddWidget()
  }
}
