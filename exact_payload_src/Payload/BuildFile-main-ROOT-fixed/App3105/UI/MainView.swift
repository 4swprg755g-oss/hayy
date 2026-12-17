import SwiftUI

struct PatchFeature: Identifiable {
    let id: String
    let name: String
    let filename: String
    let sizeText: String
    let accentHex: String
    let icon: String
}

struct MainView: View {
    @ObservedObject private var logger = Logger.shared
    @State private var selectedTab: Int = 0
    @State private var enabledStates: [String: Bool] = [
        "AIM_BODY_70_ATEN": false,
        "AIM_ATEN": false,
        "AIMBODY_70": false,
        "AIMDRAG_FIX": false,
        "AIMLOCK_ATEN": false,
        "CHAMS_7_MAU": false,
        "CHAMS_HONG": false
    ]

    private let features: [PatchFeature] = [
        PatchFeature(id: "AIM_BODY_70_ATEN", name: "AIM BODY 70- x ATEN FFVN", filename: "AIM BODY 70- x ATEN FFVN.3105", sizeText: "48 KB", accentHex: "2ED5B8", icon: "scope"),
        PatchFeature(id: "AIM_ATEN", name: "AIM x ATEN FFVN", filename: "AIM x ATEN FFVN.3105", sizeText: "48 KB", accentHex: "38BDF8", icon: "target"),
        PatchFeature(id: "AIMBODY_70", name: "AIMBODY 70- FFVN", filename: "AIMBODY 70- FFVN.3105", sizeText: "48 KB", accentHex: "818CF8", icon: "figure.stand"),
        PatchFeature(id: "AIMDRAG_FIX", name: "AIMDRAG FIX FFVN", filename: "AIMDRAG FIX FFVN.3105", sizeText: "48 KB", accentHex: "FBBF24", icon: "hand.draw.fill"),
        PatchFeature(id: "AIMLOCK_ATEN", name: "AIMLOCK x ATEN FFVN", filename: "AIMLOCK x ATEN FFVN.3105", sizeText: "48 KB", accentHex: "F87171", icon: "lock.fill"),
        PatchFeature(id: "CHAMS_7_MAU", name: "CHAMS 7 MÀU FFVN", filename: "CHAMS 7 MÀU FFVN.3105", sizeText: "1.7 MB", accentHex: "A78BFA", icon: "paintpalette.fill"),
        PatchFeature(id: "CHAMS_HONG", name: "CHAMS HỒNG FFVN", filename: "CHAMS HỒNG FFVN.3105", sizeText: "387 KB", accentHex: "F472B6", icon: "sparkles")
    ]

    var body: some View {
        TabView(selection: $selectedTab) {
            // Tab 1: Trang chủ (trống)
            ZStack {
                Color(hex: "0A0E17")
                    .ignoresSafeArea()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Trang chủ")
            }
            .tag(0)

            // Tab 2: Chức năng (7 gói patch bật/tắt)
            NavigationView {
                ZStack {
                    Color(hex: "0A0E17")
                        .ignoresSafeArea()

                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(features) { item in
                                let isOn = Binding<Bool>(
                                    get: { enabledStates[item.id] ?? false },
                                    set: { newValue in
                                        enabledStates[item.id] = newValue
                                        logger.log("[Chức năng] \(item.name): \(newValue ? "BẬT" : "TẮT") (\(item.filename))")
                                    }
                                )

                                HStack(spacing: 14) {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                                            .fill(Color(hex: item.accentHex).opacity(0.16))
                                            .frame(width: 44, height: 44)
                                        Image(systemName: item.icon)
                                            .font(.system(size: 18, weight: .semibold))
                                            .foregroundColor(Color(hex: item.accentHex))
                                    }

                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(item.name)
                                            .font(.subheadline.weight(.semibold))
                                            .foregroundColor(.white)
                                            .lineLimit(1)
                                        Text("\(item.filename) · \(item.sizeText)")
                                            .font(.caption2)
                                            .foregroundColor(.white.opacity(0.55))
                                            .lineLimit(1)
                                    }

                                    Spacer(minLength: 8)

                                    Toggle("", isOn: isOn)
                                        .labelsHidden()
                                        .tint(Color(hex: item.accentHex))
                                }
                                .padding(14)
                                .background(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .fill(Color(hex: "141A28"))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                                .stroke(
                                                    (enabledStates[item.id] ?? false)
                                                        ? Color(hex: item.accentHex).opacity(0.55)
                                                        : Color.white.opacity(0.07),
                                                    lineWidth: 1
                                                )
                                        )
                                )
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Chức năng")
                            .font(.headline.weight(.semibold))
                            .foregroundColor(.white)
                    }
                }
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .tabItem {
                Image(systemName: "slider.horizontal.3")
                Text("Chức năng")
            }
            .tag(1)
        }
        .accentColor(Color(hex: "2ED5B8"))
        .preferredColorScheme(.dark)
    }
}
