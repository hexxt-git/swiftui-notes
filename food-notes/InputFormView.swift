import SwiftUI

struct InputFormView: View {
    @Binding var name: String
    @Binding var note: String
    @Binding var color: Color

    let onAddNote: () -> Void
    let onReset: () -> Void
    
    @State private var showResetConfirmation: Bool = false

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
            ColorPicker("Color", selection: $color)
            Spacer().frame(height: 10)
            HStack {
                Spacer()
                Button("Reset") {
                    showResetConfirmation = true
                }
                .buttonStyle(.bordered)
                .disabled(name.isEmpty && note.isEmpty)
                .tint(.red)
                .confirmationDialog(
                    "Reset Form",
                    isPresented: $showResetConfirmation,
                    titleVisibility: .visible
                ) {
                    Button("Reset", role: .destructive) {
                        onReset()
                    }
                    Button("Cancel", role: .cancel) { }
                } message: {
                    Text("Are you sure you want to reset the form? This will clear all entered data.")
                }
                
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
    @State @Previewable var color: Color = .blue

    return InputFormView(
        name: $name,
        note: $note,
        color: $color,
        onAddNote: {},
        onReset: {}
    )
}
