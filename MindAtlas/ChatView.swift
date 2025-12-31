//
//  ChatView.swift
//  GovBot
//
//  Created by Leroy Osagie on 28.10.25.
//

import SwiftUI
import Charts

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

#Preview {
    ChatView(test: KolbeIndexTest())
}

