import SwiftUI

struct InfoSheet: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("About Notes")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("A simple note-taking app for tracking your notes.")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Features")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    FeatureRow(icon: "square.and.pencil", title: "Create Notes", description: "Add notes with names, descriptions, and colors")
                    FeatureRow(icon: "checkmark.square", title: "Mark Complete", description: "Check off completed items")
                    FeatureRow(icon: "paintpalette", title: "Color Coding", description: "Organize notes with different colors")
                    FeatureRow(icon: "square.on.square", title: "Duplicate", description: "Copy existing notes quickly")
                    FeatureRow(icon: "pencil", title: "Edit", description: "Modify existing notes anytime")
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Version 1.0")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Text("Built with SwiftUI")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
            .navigationTitle("Info")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        isPresented = false
                    }.buttonStyle(.bordered).tint(.blue)
                }.sharedBackgroundVisibility(.hidden)
            }
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
}

#Preview {
    @State @Previewable var isPresented = true
    
    return InfoSheet(isPresented: $isPresented)
}
