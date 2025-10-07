import SwiftUI

struct Item: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var note: String
    var time: String
}

struct ContentView: View {
    @State var name: String = ""
    @State var note: String = ""
    @State var items: [Item] = []

    @State var open: Bool = false
    @State var selectedItem: Int? = nil
    @State var editingName: String = ""
    @State var editingNote: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HeaderView()

            InputFormView(
                name: $name,
                note: $note,
                onAddNote: addNote,
                onReset: resetForm
            )

            NoteListView(
                items: $items,
                onEditNote: editNote,
                onDuplicateNote: duplicateNote,
                onDeleteNote: deleteNote
            )
        }
        .padding()
        .sheet(isPresented: $open) {
            EditNoteSheet(
                isPresented: $open,
                editingName: $editingName,
                editingNote: $editingNote,
                onSave: saveEditedNote,
                onCancel: cancelEdit
            )
        }
    }

    private func insertNote(name: String, note: String) {
        let currentTime = DateFormatter.localizedString(
            from: Date(), dateStyle: .none, timeStyle: .short)
        let newItem = Item(name: name, note: note, time: currentTime)
        withAnimation(.easeOut(duration: 0.3)) {
            items.append(newItem)
        }
    }

    private func addNote() {
        if name.isEmpty { return }
        insertNote(name: name, note: note)
        name = ""
        note = ""
    }

    private func resetForm() {
        name = ""
        note = ""
    }

    private func editNote(index: Int) {
        selectedItem = index
        editingName = items[index].name
        editingNote = items[index].note
        open = true
    }

    private func deleteNote(index: Int) {
        _ = withAnimation(.easeIn(duration: 0.2)) {
            items.remove(at: index)
        }
    }

    private func duplicateNote(index: Int) {
        insertNote(name: items[index].name, note: items[index].note)
    }

    private func saveEditedNote() {
        if let selectedIndex = selectedItem {
            items[selectedIndex].name = editingName
            items[selectedIndex].note = editingNote
        }
        open = false
    }

    private func cancelEdit() {
        open = false
    }
}

#Preview {
    ContentView()
}
