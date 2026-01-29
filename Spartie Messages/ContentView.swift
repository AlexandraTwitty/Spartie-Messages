//
//  ContentView.swift
//  Spartie Messages
//
//  Created by Alexandra Twitty on 1/28/26.
//

import SwiftUI

struct Message: Identifiable {
    let id : UUID
    let date : Date
    let message: String
    
    init(message: String) {
        self.id = UUID()
        self.message = message
        self.date = Date()
    }
}

func getDateFormat(date:Date) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "MM/dd/yy, h:mm a"
    return formatter.string(from: date)
}

struct MessageView: View {
    let message: Message
    
    
    var body: some View {
        HStack {
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text(message.message)
                    .padding(10)
                    .font(.system(size:20))
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
                
                Text(getDateFormat(date: message.date))
                    .font(.caption2)
                    .foregroundColor(.gray)
                    .padding(.trailing, 8)
            }
        }
    }
    
}

struct ContentView: View {
    @State private var inputText: String = ""
    @State private var messages: [Message] = []
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                
                List {
                    ForEach(messages) { msg in
                        MessageView(message: msg)
                            .id(msg.id)
                            .listRowSeparator(.hidden)
                    }
                }
                .listStyle(.plain)
                .onTapGesture {
                    // Focus away from text field when click outside
                    isInputFocused = false
                }
                // Scroll implementation
                .onChange(of: messages.count) { _, _ in
                    if let lastID = messages.last?.id {
                        withAnimation {
                            proxy.scrollTo(lastID, anchor: .bottom)
                        }
                    }
                }
            }
            HStack(spacing: 12) {
                HStack(spacing:8) {
                    TextField("Spartie Message", text: $inputText)
                        .font(.system(size: 20))
                        .focused($isInputFocused)
                    // Allows user to press enter to send
                        .onSubmit {
                            send()
                            // Keeps text field active
                            isInputFocused = true
                        }
                    
                    Button {
                        send()
                    }
                label:
                    {
                        Image(systemName: "arrow.up.message.fill")
                            .font(.system(size: 30))
                    }
                    .buttonStyle(.plain)
                    .foregroundColor(.blue)
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 12)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(50)
            }
            .padding(.horizontal, 16)
        }
    }
    
    // Function send to deliver messages
    private func send() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        messages.append(Message(message: trimmed))
        inputText = ""
    }
}


#Preview {
    ContentView()
}
