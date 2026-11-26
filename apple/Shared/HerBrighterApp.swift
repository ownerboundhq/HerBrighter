import SwiftUI
import HealthKit

@main
struct HerBrighterApp: App {
    var body: some Scene { WindowGroup { Dashboard() } }
}

@MainActor final class HealthReader: ObservableObject {
    private let store = HKHealthStore()
    @Published var steps: Int?
    @Published var status = "Health access is optional."
    func read() async {
        guard HKHealthStore.isHealthDataAvailable(), let type = HKQuantityType.quantityType(forIdentifier: .stepCount) else {
            status = "Health data unavailable on this device."; return
        }
        do {
            try await store.requestAuthorization(toShare: [], read: [type])
            let start = Calendar.current.startOfDay(for: Date())
            let predicate = HKQuery.predicateForSamples(withStart: start, end: Date(), options: .strictStartDate)
            store.execute(HKStatisticsQuery(quantityType: type, quantitySamplePredicate: predicate, options: .cumulativeSum) { [weak self] _, result, error in
                let value = result?.sumQuantity()?.doubleValue(for: .count())
                Task { @MainActor in
                    self?.steps = value.map { Int($0) }
                    self?.status = error != nil ? "Could not read activity." : value == nil ? "No readable activity data." : "Today's recorded steps"
                }
            })
        } catch { status = "Health authorization was not completed." }
    }
}

struct Dashboard: View {
    @StateObject private var health = HealthReader()
    @State private var done: Set<Int> = []
    @State private var observations: [String] = []
    @State private var currentDay = Calendar.current.startOfDay(for: Date())
    private let labels = ["Check in", "Learn something", "Gentle movement", "Nourish yourself", "Rest break", "Wind down"]
    private let names = ["Understand", "Strengthen", "Restore"]
    private let colors: [Color] = [.pink, .green, .purple]
    private func progress(_ i: Int) -> Double { Double([i*2,i*2+1].filter { done.contains($0) }.count)/2 }
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    Text("Every phase of you.").font(.headline)
                    ZStack {
                        ForEach(0..<3) { i in
                            Circle().stroke(colors[i].opacity(0.18), lineWidth: 12).padding(CGFloat(i)*17)
                            Circle().trim(from: 0, to: progress(i)).stroke(colors[i], style: StrokeStyle(lineWidth: 12, lineCap: .round)).rotationEffect(.degrees(-90)).padding(CGFloat(i)*17)
                        }
                        Text("\(done.count)/6").font(.headline)
                    }.frame(width: 132, height: 132).accessibilityLabel("\(done.count) of six goals complete")
                    ForEach(0..<3) { i in
                        Text(names[i]).font(.caption).foregroundStyle(colors[i])
                        ForEach([i*2,i*2+1], id: \.self) { j in
                            Button { if done.contains(j) { done.remove(j) } else { done.insert(j) } } label: {
                                Label(labels[j], systemImage: done.contains(j) ? "checkmark.circle.fill" : "circle").frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    Text("Quick symptom log").font(.headline)
                    ForEach(["Hot flash","Brain fog","Fatigue","Feeling good"], id: \.self) { label in
                        Button(label) { observations.append(label + " · " + Date().formatted(date: .omitted, time: .shortened)) }
                    }
                    ForEach(Array(observations.enumerated()), id: \.offset) { item in Text(item.element).font(.caption) }
                    Button("Read Apple Health steps") { Task { await health.read() } }
                    if let steps = health.steps { Text("\(steps) steps") }
                    Text(health.status).font(.caption)
                    Text("Prototype · use fictional observations only. No diagnosis. Data resets when app closes.").font(.caption2)
                }.padding()
            }.navigationTitle("HerBrighter")
            .onAppear {
                let now = Calendar.current.startOfDay(for: Date())
                if currentDay != now { currentDay = now; done.removeAll() }
            }
        }
    }
}
