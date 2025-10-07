import SwiftUI

struct InputFormView: View {
    @Binding var name: String
    @Binding var note: String
    let onAddNote: () -> Void
    let onReset: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Name:")
            TextField("Enter Name", text: $name)
                .textFieldStyle(.roundedBorder)
            Spacer().frame(height: 10)
            Text("Note:")
            ZStack(alignment: .topLeading) {
                TextEditor(text: $note)
                    .background(Color.primary.colorInvert())
                    .cornerRadius(5)
                    .overlay(
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(.black, lineWidth: 1 / 3)
                            .opacity(0.3)
                    ).frame(height: 80)
                if note.isEmpty { Text("Enter Note").opacity(0.2).padding(5.5) }
            }
            Spacer().frame(height: 10)
            HStack {
                Spacer()
                Button("Reset") {
                    onReset()
                }.buttonStyle(.bordered).disabled(name.isEmpty && note.isEmpty)
                Button("Add Note") {
                    onAddNote()
                }.buttonStyle(.borderedProminent).disabled(name.isEmpty)
            }
        }
    }
}

#Preview {
    @State @Previewable var name = ""
    @State @Previewable var note = ""

    return InputFormView(
        name: $name,
        note: $note,
        onAddNote: {},
        onReset: {}
    )
}
