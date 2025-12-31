//
//  Chat.swift
//  GovBot
//
//  Created by Leroy Osagie on 28.10.25.
//
import Foundation
import Combine
import SwiftUI
import Charts

class Chat: Identifiable, ObservableObject {
    
    let id: String
    let creationDate: NSDate
    var title: String
    @Published var messages: [Message]
    
    init(title: String) {
        self.id = UUID().uuidString
        self.creationDate = NSDate.init()
        self.title = title
        messages = []
    }
    
    private func addMessage(_ message: Message) {
        messages.append(message)
    }
 
    func addSystemMsg(fromString message: String) {
        let msg = Message(text: message, date: NSDate.init(), author: Author.SYSTEM)
        addMessage(msg)
    }
    
    func addUserMsg(message: String) {
        let msg = Message(text: message, date: NSDate.init(), author: Author.USER)
        addMessage(msg)
    }
    
    func reset() {
        messages.removeAll()
    }
}

struct Message: Hashable {
    let text: String
    let date: NSDate
    let author: Author
}

enum Author: String, Codable {
    case SYSTEM
    case USER
}

struct ChatView: View {
    @State var test: Test
    @State private var input = ""
    @State private var documents: [FileDocument] = []
    @FocusState private var isFocused: Bool
    @Environment(\.dismiss) private var dismiss
    @State private var showingDeleteConfirm = false
    @State private var showingClearConfirm = false
    @State private var showingInfoPopover = false
    @State private var showingChart = false
    
    @ObservedObject var catalog: Catalogue
    
    
    
    var inputLabel = "Neue Nachricht"
    
    var body: some View {
        
        VStack() {
            progressBar
            // Messages list using ScrollViewReader so we can scroll to bottom
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(test.chat.messages.indices, id: \.self) { i in
                            MessageBubble(message: test.chat.messages[i])
                                .id(i)
                        }
                    }
                    .padding()
                }
                .onAppear { scrollToBottom(proxy) }
                .onChange(of: test.chat.messages.count) { _ in scrollToBottom(proxy) }
            }
            // Input bar
            inputBar
            // Floating sticky progress bar overlay
            .padding(.top, 48)
        }
        .overlay(alignment: .top) {
        }
        .navigationTitle(test.chat.title)
        .toolbar {
            ToolbarItem() {
                Button() {
                    showingChart = true
                } label: {
                    Image(systemName: "chart.pie")
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button{
                        showingInfoPopover = true
                    } label: {
                        HStack {
                            Image(systemName: "info.circle")
                            Text("Info")
                        }
                    }
                    Button{
                        showingClearConfirm = true
                    } label: {
                        HStack {
                            Image(systemName: "clear")
                            Text("Vorgang zurücksetzen")
                        }
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .confirmationDialog("Diesen Vorgang abbrechen und löschen?", isPresented: $showingDeleteConfirm, titleVisibility: .visible) {
            Button("Löschen", role: .destructive) {
                // Remove current chat from data source and dismiss the view
                deleteCurrentChatAndClose()
            }
            Button("Abbrechen", role: .cancel) { }
        }
        .confirmationDialog("Diesen Vorgang zurücksetzen und neu beginnen?", isPresented: $showingClearConfirm, titleVisibility: .visible) {
            Button("Löschen", role: .destructive) {
                // Remove current chat from data source and dismiss the view
                test.reset()
            }
            Button("Abbrechen", role: .cancel) { }
        }
        .popover(isPresented: $showingInfoPopover) {
            Button(role: .cancel) {
                showingInfoPopover = false
            } label: {
                HStack {
                    Spacer()
                    Image(systemName: "x.circle")
                }
                .padding()
            }
            ScrollView{
                Text(test.info)
                    .padding()
            }
        }
        .popover(isPresented: $showingChart) {
            Button(role: .cancel) {
                showingChart = false
            } label: {
                HStack {
                    Spacer()
                    Image(systemName: "x.circle")
                }
                .padding()
            }
            let score = test.getScore()
            ResultView(result: score)
        }
    }
    
    var progressBar: some View {
        // Compute progress from the test if possible
        let total = max(test.catalogue.questions.count, 1)
        let answered = min(test.catalogue.count, total)
        let progress = Double(answered) / Double(total)
        return VStack {
            HStack(spacing: 12) {
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.secondary.opacity(0.2))
                        .frame(height: 10)
                    Capsule().fill(Color.accentColor)
                        .frame(width: max(10, (UIScreen.main.bounds.width - 64) * progress), height: 10)
                        .animation(.easeInOut(duration: 0.25), value: progress)
                }
                Text("\(test.catalogue.count)/\(test.catalogue.questions.count)")
                    .font(.caption).monospacedDigit()
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(.ultraThinMaterial, in: Capsule())
            .shadow(color: .black.opacity(0.15), radius: 6, x: 0, y: 3)
        }
        .padding(.top, 8)
        .frame(maxWidth: .infinity, alignment: .top)
    }
    
    var inputBar: some View {
        HStack {
            // Text input
            TextField(inputLabel, text: $input)
                .keyboardType(.decimalPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .focused($isFocused)
                .onSubmit {
                    submitMessage()
                }
            
            // Submit
            Button {
                submitMessage()
            } label: {
                Image(systemName: "paperplane.fill")
            }
            .disabled(input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding()
        .background(.ultraThinMaterial)
        .onAppear {
            isFocused = true
        }
        .onChange(of: test.chat.messages) { _ in
            isFocused = true
        }
    }
    
    
    init(test: Test) {
        self.test = test
        test.begin()
        catalog = test.catalogue
    }
    
    func submitMessage() {
        let trimmed = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        // Use input before clearing it
        test.chat.addUserMsg(message: trimmed)
        evalInput(input: trimmed)
        input = ""
    }
    
    func evalInput(input: String) -> Bool {
        guard let answer = Int(input),
        answer > 0 && answer <= 10 else {
            test.chat.addSystemMsg(fromString: "Bitte nur Zahlen von 1 bis 10 angeben")
            return false
        }
        //save answer
        test.catalogue.setAnswer(answer: String(answer))
        // todo
        
        //get next
        if test.catalogue.hasNextQuestion() {
            test.chat.addSystemMsg(fromString: test.catalogue.getNextQuestion()!.text)
        } else {
            //ResultView
            showingChart = true
        }
        
        return true
    }
    
    private func deleteCurrentChatAndClose() {
        // TODO: Replace the following with actual deletion logic for your model/store
        // Example pseudocode:
        // chatsStore.delete(chat)
        // After deletion, dismiss the current view
        dismiss()
    }
    
    private func bindScore(scores: [Int]) -> [(String, Int)] {
        var result = [(String, Int)]()
        var values = scores
        let categories = ["Fact Finder", "Follow Thru", "Quick Start", "Implementor"]
        while values.count < categories.count {
            values.append(0)
        }
        for i in 0..<categories.count {
            result.append((categories[i], scores[i]))
        }
        return result
    }
}

private func scrollToBottom(_ proxy: ScrollViewProxy) {
    // Scroll to the last message if available
    // Using indices ensures stable IDs
    // If there are no messages, do nothing
    // Dispatch to the next run loop to ensure layout has updated
    DispatchQueue.main.async {
        // Find the last index based on chat messages count
        // Since this is a free function, we cannot access `chat` directly here.
        // We'll rely on the fact that callers compute the last index and pass via proxy.scrollTo.
    }
}

// Overload helper as a View extension to access state
private extension View {
    func scrollToBottom(_ proxy: ScrollViewProxy, count: Int) {
        DispatchQueue.main.async {
            guard count > 0 else { return }
            proxy.scrollTo(count - 1, anchor: .bottom)
        }
    }
}

// Update ChatView to use the helper that knows the count
extension ChatView {
    private func scrollToBottom(_ proxy: ScrollViewProxy) {
        scrollToBottom(proxy, count: test.chat.messages.count)
    }
}

struct InputView: View {
    @State private var input = ""
    @State private var documents: [FileDocument] = []
    var inputLabel: String
    
    
    var body: some View {
        HStack{
            //Documents
            Button{
                //todo
            } label: {
                Image(systemName:
                        documents.isEmpty ? "plus.circle" : "plus.circle.fill")
            }
            .badge(documents.count)
            //Input
            TextField(inputLabel, text: $input)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                
            //Submit
            Button{
                print("Neuer Vorgang: \(input)")
                //Use input before clearing it
                input = ""
            } label: {
                Image(systemName: "paperplane.fill")
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        
    }
}

struct BarChart: View {
    let data: [(String, Int)] = [
    ("A", 10),
    ("B", 20),
    ("C", 30),
    ("D", 40)]
    
    var body: some View {
        Chart {
            ForEach(data, id: \.0) { pair in
                let (label, value) = pair
                BarMark(
                    x: .value("Kategorie", label),
                    y: .value("Wert", value)
                )
            }
        }
        .frame(height: 200)
        .padding()
    }
}

struct MessageBubble: View {
    let message: Message
    var body: some View {
        HStack(alignment: .bottom) {
            if message.author == .USER { Spacer(minLength: 40) }
            Text(message.text)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(message.author == .USER ? Color.blue : Color(.systemGray5))
                )
                .foregroundStyle(message.author == .USER ? .white : .primary)
                .frame(maxWidth: UIScreen.main.bounds.width * 0.66,
                       alignment: message.author == .USER ? .trailing : .leading)
            if message.author == .SYSTEM { Spacer(minLength: 40) }
        }
    }
}

#Preview {
    ChatView(test: KolbeIndexTest())
}
