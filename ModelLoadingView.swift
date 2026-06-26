import SwiftUI

struct ModelLoadingView: View {
    
    @State private var ready = false
    
    var body: some View {
        Group {
            if ready {
                ContentView()
            } else {
                VStack(spacing: 20) {
                    
                    ProgressView()
                        .scaleEffect(2)
                    
                    Text("Preparing AI Model...")
                        .font(.title3.bold())
                    
                    Text("This happens only the first time")
                        .foregroundColor(.gray)
                }
                .task {
                    await warmupModel()
                    ready = true
                }
            }
        }
    }
    
    func warmupModel() async {
        await Task.detached(priority: .userInitiated) {
            _ = SignPredictor.shared
        }.value
    }
}
