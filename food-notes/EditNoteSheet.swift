import SwiftUI

struct EditNoteSheet: View {
    @Binding var isPresented: Bool
    @Binding var editingName: String
    @Binding var editingNote: String
    @Binding var editingColor: Color
    let onSave: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Name:")
            TextField("Enter Name", text: $editingName)
                .textFieldStyle(.roundedBorder)
            Spacer().frame(height: 10)
            Text("Note:")
            ZStack(alignment: .topLeading) {
                TextEditor(text: $editingNote)
                    .background(Color.primary.colorInvert())
                    .cornerRadius(5)
                    .overlay(
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(.black, lineWidth: 1 / 3)
                            .opacity(0.3)
                    ).frame(height: 80)
                if editingNote.isEmpty {
                    Text("Enter Note").opacity(0.2).padding(5.5)
                }
            }
            Spacer().frame(height: 10)
            ColorPicker("Color", selection: $editingColor)
            Spacer().frame(height: 10)
            HStack {
                Spacer()
                Button("Cancel") {
                    onCancel()
                }.buttonStyle(.bordered)
                Button("Done") {
                    onSave()
                }.buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    @State @Previewable var isPresented = true
    @State @Previewable var editingName = "Sample Name"
    @State @Previewable var editingNote = "Sample Note"
    @State @Previewable var editingColor: Color = .blue

    return EditNoteSheet(
        isPresented: $isPresented,
        editingName: $editingName,
        editingNote: $editingNote,
        editingColor: $editingColor,
        onSave: {},
        onCancel: {}
    )
}
