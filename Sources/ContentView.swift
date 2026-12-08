import SwiftUI

struct ContentView: View {
    @AppStorage("tapCount") private var tapCount = 0
    @AppStorage("step") private var step = 1

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 56))
                            .foregroundColor(.green)
                            .accessibilityHidden(true)

                        Text("IPA 测试计数器")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("用于测试界面交互、数据保存和云端打包")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 24)

                    VStack(spacing: 8) {
                        Text("当前计数")
                            .font(.headline)
                            .foregroundColor(.secondary)

                        Text("\(tapCount)")
                            .font(.system(size: 72, weight: .bold, design: .rounded))
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                            .accessibilityIdentifier("countLabel")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 28)
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(20)

                    VStack(spacing: 16) {
                        Stepper("每次增减：\(step)", value: $step, in: 1...10)
                            .accessibilityIdentifier("stepper")

                        HStack(spacing: 12) {
                            Button(action: { tapCount -= step }) {
                                Label("减少", systemImage: "minus")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                            }
                            .buttonStyle(.bordered)
                            .tint(.orange)
                            .accessibilityIdentifier("decreaseButton")

                            Button(action: { tapCount += step }) {
                                Label("增加", systemImage: "plus")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                            }
                            .buttonStyle(.borderedProminent)
                            .accessibilityIdentifier("increaseButton")
                        }

                        Button("清零", role: .destructive) {
                            tapCount = 0
                        }
                        .buttonStyle(.bordered)
                        .disabled(tapCount == 0)
                        .accessibilityIdentifier("resetButton")
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Label("测试建议", systemImage: "list.bullet")
                            .font(.headline)

                        Text("1. 点击增加或减少，确认数字与按钮状态正确变化。")
                        Text("2. 调整步长，确认每次按设定数值增减。")
                        Text("3. 完全退出后重新打开，确认计数和步长仍然保留。")
                    }
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(16)
                }
                .padding(20)
            }
            .navigationTitle("HelloIPA")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
