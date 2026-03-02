//
//  Habit.swift
//  MindAtlas
//
//  Created by Leroy Osagie on 29.12.25.
//

import Foundation
import SwiftUI
import SwiftData
import Charts

struct HabitView: View {
    @Environment(\.editMode) private var editMode
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor(\Habit.title, comparator: .localizedStandard)]) private var habits: [Habit]
    @State private var showCreateHabit: Bool = false
    
    private var isEditing: Bool {
            editMode?.wrappedValue == .active
        }
    
    var body: some View {
        
        List {
            ForEach(habits) { habit in
                NavigationLink {
                    HabitDetailView(habit: habit)
                } label: {
                    HabitPreview(habit: habit)
                }
            }
            .onDelete(perform: deleteItems)
        }
        .animation(.default, value: habits)
        .navigationTitle("Meine Habits")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showCreateHabit = true
                } label: {
                    Label("Hinzufügen", systemImage: "plus")
                }
            }
            ToolbarItem() {
                Button {
                    toggleEditMode()
                } label: {
                    Label(isEditing ? "Fertig" : "Bearbeiten",
                          systemImage: isEditing ? "checkmark" : "pencil")
                }
            }
        }
        .sheet(isPresented: $showCreateHabit) {
            CreateView { newHabit in
                modelContext.insert(newHabit)
                showCreateHabit = false
            }
            
        }
    }
    
    private func toggleEditMode() {
            let isEditing = editMode?.wrappedValue.isEditing == true
            editMode?.wrappedValue = isEditing ? .inactive : .active
        }

    private func addItem() {
        withAnimation {
            let habit = Habit(title: "Training", subtitle: "3x/Woche", image: "figure.strengthtraining.traditional", trend: .up)
            modelContext.insert(habit)
            do {
                try modelContext.save()
            } catch {
                print("Failed to save new habit: \(error)")
            }
            // Defer printing to the next run loop so @Query has time to refresh
            DispatchQueue.main.async {
                print("Habits count after insert:", habits.count)
            }
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(habits[index])
            }
        }
    }
}

struct CreateView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var habit: Habit = Habit(title: "", subtitle: "", image: "target", trend: .flat)
    let onSave: (Habit) -> Void

    var body: some View {
        VStack {
            Text("Neues Habit erstellen")
                .font(.title)
            Spacer()
            TextField("Name:", text: $habit.title)
            TextField("Beschreibung:", text: $habit.subtitle)
        Spacer()
            Button {
                onSave(habit)
                dismiss()
            } label: {
                Label("Speichern", systemImage: "checkmark.rectangle")
            }
            .labelStyle(.iconOnly)
        }
        .padding()
    }
}


@Model
class Habit: Identifiable{
    var id: UUID = UUID()
    var title: String
    var subtitle: String
    var trend: String
    var image: String
    var logs: [Date] = []
    
    init(title: String, subtitle: String = "", image: String, trend: Trend) {
        self.title = title
        self.subtitle = subtitle
        self.image = image
        self.trend = trend.rawValue
    }
    
    func addEntry() {
        logs.append(Date())
    }
    
    func deleteEntry(_ date: Date) {
        if let index = logs.firstIndex(of: date) {
            logs.remove(at: index)
        }
    }
}


struct HabitPreview: View {
    var habit: Habit
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: habit.image)
                    .font(.system(size: 40))
                    .foregroundColor(.blue)
                VStack() {
                    Text(habit.title)
                        .font(.title)
                    Text(habit.subtitle)
                        .font(.caption)
                }
                TrendView(trend: Trend(rawValue: habit.trend) ?? .flat)
            }
        }
    }
}

struct HabitDetailView: View {
    @State private var logToDelete: Date? = nil
    @State private var deleteConfirmation: Bool = false
    var habit: Habit
    var body: some View {
        Text(habit.title)
            .font(.largeTitle)
        Text(habit.subtitle)
            .font(.callout)
        ScrollView {
            LazyVStack(spacing: 24, pinnedViews: [.sectionHeaders]) {
                chart
                calender
                logs
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Bearbeiten") {
                    //todo
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Hinzufügen") {
                    habit.addEntry()
                }
            }
        }
        .navigationTitle("Insights")
        .confirmationDialog("Bist du sicher ?", isPresented: $deleteConfirmation, titleVisibility: .visible) {
            if let logToDelete {
                Text(logToDelete, style: .date)
                Button("Delete", role: .destructive) {
                    habit.deleteEntry(logToDelete)
                    self.logToDelete = nil
                    deleteConfirmation = false
                }
            }
            Button("Abbrechen", role: .cancel) {
                self.logToDelete = nil
                deleteConfirmation = false
            }
            
            
        }
        
    }
    
    var chart: some View {
        VStack(alignment: .leading) {
            Text("Aktivität")
                .font(.title2)
                .padding(.horizontal)
            
            Chart(dailyLogCounts) { entry in
                LineMark(
                    x: .value("Tag", entry.day),
                    y: .value("Anzahl", entry.count)
                )
                PointMark(
                    x: .value("Tag", entry.day),
                    y: .value("Anzahl", entry.count)
                )
            }
            .frame(height: 220)
            .padding()
        }
    }
    
    var calender: some View {
        VStack() {
            HStack() {
                Text("Kalender")
                    .font(.title2)
                    .padding(15)
                Spacer()
            }
        }
    }
    
    var logs: some View {
        Section {
            LazyVStack(spacing: 8) {
                ForEach(habit.logs, id: \.self) { log in
                    HStack {
                        Text(log, style: .date)
                        Spacer()
                        Text(log, style: .time)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .swipeActions {
                        Button(role: .destructive) {
                            logToDelete = log
                            deleteConfirmation = true
                        } label: {
                            Image(systemName: "trash")
                        }
                    }
                }
            }
            .padding(.horizontal)
        } header: {
            Text("Dein Habit Log")
        }
    }
    
    var dailyLogCounts: [DailyLogCount] {
        let calendar = Calendar.current
        
        let grouped = Dictionary(grouping: habit.logs) { date in
            calendar.startOfDay(for: date)
        }
        
        return grouped
            .map { day, logs in
                DailyLogCount(day: day, count: logs.count)
            }
            .sorted { $0.day < $1.day }
    }
}

enum Trend: String {
    case up
    case down
    case flat
    
    var systemImageName: String {
        switch self {
        case .up:
            return "chart.line.uptrend.xyaxis"
        case .down:
            return "chart.line.downtrend.xyaxis"
        case .flat:
            return "chart.line.flattrend.xyaxis"
        }
    }
    
    var imageColor: Color {
        switch self {
        case .up:
            return .green
        case .down:
            return .red
        case .flat:
            return .gray
        }
    }
}

struct TrendView: View {
    var trend: Trend
    var body: some View {
        Image(systemName: trend.systemImageName)
            .font(.system(size: 40))
            .foregroundColor(trend.imageColor)
    }
}

struct DailyLogCount: Identifiable {
    let id = UUID()
    let day: Date
    let count: Int
}

#Preview {
    HabitView()
        .modelContainer(for: Habit.self, inMemory: true)
}

