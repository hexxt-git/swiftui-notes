import SwiftUI

struct Item: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var note: String
    var color: Color
    var time: String
    var isCompleted: Bool = false
}

struct ContentView: View {
    @State var name: String = ""
    @State var note: String = ""
    @State var color: Color = .blue
    @State var items: [Item] = []

    @State var open: Bool = false
    @State var inspectorOpen: Bool = false
    @State var selectedItem: Int? = nil
    @State var editingName: String = ""
    @State var editingNote: String = ""
    @State var editingColor: Color = .blue

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            InputFormView(
                name: $name,
                note: $note,
                color: $color,
                onAddNote: addNote,
                onReset: resetForm
            )

            NoteListView(
                items: $items,
                onEditNote: editNote,
                onDuplicateNote: duplicateNote,
                onDeleteNote: deleteNote,
                onToggleComplete: toggleComplete
            )
            
        }
        .padding()
        .toolbar {
            
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    inspectorOpen = true
                }) {
                    Image(systemName: "info").imageScale(.small).tint(.blue )
                }
            }
        }.sheet(isPresented: $inspectorOpen){
            InfoSheet(isPresented: $inspectorOpen)
        }
        .sheet(isPresented: $open) {
            EditNoteSheet(
                isPresented: $open,
                editingName: $editingName,
                editingNote: $editingNote,
                editingColor: $editingColor,
                onSave: saveEditedNote,
                onCancel: cancelEdit
            )
        }
        
    }

    private func insertNote(name: String, note: String, color: Color) {
        let currentTime = DateFormatter.localizedString(
            from: Date(), dateStyle: .none, timeStyle: .short)
        let newItem = Item(name: name, note: note, color: color.coerce(), time: currentTime)
        withAnimation(.easeInOut(duration: 0.4)) {
            items.append(newItem)
        }
    }

    private func addNote() {
        if name.isEmpty { return }
        insertNote(name: name, note: note, color: color)
        name = ""
        note = ""
        color = .blue
    }

    private func resetForm() {
        name = ""
        note = ""
        color = .blue
    }

    private func editNote(index: Int) {
        selectedItem = index
        editingName = items[index].name
        editingNote = items[index].note
        editingColor = items[index].color
        open = true
    }

    private func deleteNote(index: Int) {
        _ = withAnimation(.easeInOut(duration: 0.2)) {
            items.remove(at: index)
        }
    }

    private func duplicateNote(index: Int) {
        insertNote(name: items[index].name, note: items[index].note, color: items[index].color)
    }

    private func saveEditedNote() {
        if let selectedIndex = selectedItem {
            items[selectedIndex].name = editingName
            items[selectedIndex].note = editingNote
            items[selectedIndex].color = editingColor
        }
        open = false
    }

    private func cancelEdit() {
        open = false
    }

    private func toggleComplete(index: Int) {
        withAnimation(.easeInOut(duration: 0.2)) {
            items[index].isCompleted.toggle()
        }
    }
}

#Preview {
    NavigationStack {
        ContentView()
    }
    .navigationTitle("Notes")
}
