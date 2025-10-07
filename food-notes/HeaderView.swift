import SwiftUI

struct HeaderView: View {
    var body: some View {
        Text("Note taking app")
            .font(.headline)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity, alignment: .center)
    }
}

#Preview {
    HeaderView()
}
