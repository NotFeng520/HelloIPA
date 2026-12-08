import SwiftUI

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "swift")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            Text("Hello, IPA!")
                .font(.largeTitle)
                .bold()

            Text("已点击次数：\(count)")
                .font(.title3)
                .foregroundColor(.secondary)

            Button(action: {
                count += 1
            }) {
                Text("点我测试交互")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}
