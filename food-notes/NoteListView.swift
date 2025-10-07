import SwiftUI

struct NoteListView: View {
    @Binding var items: [Item]
    let onEditNote: (Int) -> Void
    let onDuplicateNote: (Int) -> Void
    let onDeleteNote: (Int) -> Void
    let onToggleComplete: (Int) -> Void

    var body: some View {
        ZStack {
            if items.isEmpty {
                VStack {
                    Spacer()
                    Text("No Notes Added Yet").foregroundColor(.secondary)
                    Spacer()
                }.frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            ScrollView {
                VStack {
                    ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                        HStack(alignment: .top) {
                            VStack(alignment: .leading) {
                                HStack() {
                                    Toggle("", isOn: Binding(
                                        get: { item.isCompleted },
                                        set: { _ in onToggleComplete(index) }
                                    ))
                                    .toggleStyle(CheckboxToggleStyle())
                                    
                                    Text(item.name)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(item.color)
                                        .strikethrough(item.isCompleted)
                                        .opacity(item.isCompleted ? 0.6 : 1.0)
                                }
                                Text(item.note)
                                    .font(.caption)
                                    .strikethrough(item.isCompleted)
                                    .opacity(item.isCompleted ? 0.6 : 1.0)
                                Spacer()
                                Text(item.time).font(.caption2)
                            }
                            Spacer()
                            VStack {
                                Button("edit") {
                                    onEditNote(index)
                                }
                                Button("copy") {
                                    onDuplicateNote(index)
                                }
                                Button("delete") {
                                    onDeleteNote(index)
                                }.tint(.red)
                            }
                        }
                        .padding(12)
                        .background(item.color.opacity(0.1))
                        .cornerRadius(10)
                        .transition(
                            .asymmetric(
                                insertion: .move(edge: .leading).combined(with: .opacity),
                                removal: .move(edge: .trailing).combined(with: .opacity)
                            ))
                    }
                    Spacer()
                }.frame(maxWidth: .infinity)
            }.frame(maxWidth: .infinity).padding(10).background(.gray.opacity(0.1))
                .cornerRadius(12)
        }
    }
}

#Preview {
    @State @Previewable var items = [
        Item(name: "Sample Note", note: "This is a sample note", color: .blue, time: "10:30 AM")
    ]

    return NoteListView(
        items: $items,
        onEditNote: { _ in },
        onDuplicateNote: { _ in },
        onDeleteNote: { _ in },
        onToggleComplete: { _ in }
    )
}

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button(action: {
            configuration.isOn.toggle()
        }) {
            Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                .foregroundColor(configuration.isOn ? .blue : .gray)
                .font(.system(size: 20))
        }
        .buttonStyle(PlainButtonStyle())
    }
}
