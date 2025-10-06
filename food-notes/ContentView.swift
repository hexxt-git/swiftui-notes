import SwiftUI

struct ContentView: View {
    @State var name: String = "John"
    @State var email: String = "john@example.com"
    @State var message: String = "My message"

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading) {
                Text("Name:")
                TextField("Enter Name", text: $name)
                    .textFieldStyle(.roundedBorder)
            }
            VStack(alignment: .leading) {
                Text("Email:")
                TextField("Enter Email", text: $email)
                    .textFieldStyle(.roundedBorder)
            }
            
            VStack(alignment: .leading) {
                Text("Message:")
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $message)
                        .cornerRadius(8) // rounded corners
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(.fill, lineWidth: 1)
                        )
                        .frame(maxHeight: 100)
                    
                    message.isEmpty ?
                    Text("Enter Message").foregroundColor(.gray).padding(8)
                    : nil
                }
            }
            
            HStack {
                Spacer() // pushes the button to the right
                Button("Reset") {
                    name = ""
                    email = ""
                    message = ""
                    print("reset")
                }
                .buttonStyle(.glass)
                Button("Submit") {
                    print("submit")
                }
                .buttonStyle(.glassProminent)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(UIColor.systemBackground)) // optional
    }
}

#Preview {
    ContentView()
}
