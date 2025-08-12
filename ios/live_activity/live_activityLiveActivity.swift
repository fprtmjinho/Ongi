import ActivityKit
import SwiftUI
import WidgetKit

private let ongiOrange = Color(red: 1.0, green: 0.4588, blue: 0.1686)

@available(iOS 16.1, *)
struct activityLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FlutterLiveActivities.self) { context in
            let data = context.state.data
            let subtitle = data["subtitle"] ?? "혈압약 드실 시간이에요"
            let timeText = data["timeText"] ?? "오전 7:00"
            let actionLabel = data["actionLabel"] ?? "응급 전화"
            let deepLink = data["deepLink"]

            CardView(
                subtitle: subtitle,
                timeText: timeText,
                actionLabel: actionLabel
            )
            // 락스크린에서 카드만 보이도록 배경/마진 정리
            .activityBackgroundTint(.clear)
            .activitySystemActionForegroundColor(.white)
            .widgetURL(deepLink.flatMap { URL(string: $0) })

        } dynamicIsland: { context in
            // Dynamic Island(간단)
            let data = context.state.data
            let subtitle = data["subtitle"] ?? ""
            let timeText = data["timeText"] ?? ""
            let actionLabel = data["actionLabel"] ?? ""

            return DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    CardView(
                        subtitle: subtitle,
                        timeText: timeText,
                        actionLabel: actionLabel
                    )
                    .padding(.horizontal, 8)
                }
            } compactLeading: {
                Image("ongi", bundle: Bundle.main)
                    .resizable()
                    .renderingMode(.original)
                    .frame(width: 16, height: 16)
            } compactTrailing: {
                Text(timeText.isEmpty ? " " : timeText)
                    .font(.caption2)
            } minimal: {
                Image("ongi", bundle: Bundle.main)
                    .resizable()
                    .renderingMode(.template)
                    .foregroundStyle(ongiOrange)
                    .frame(width: 16, height: 16)
            }
        }
    }
}

@available(iOS 16.1, *)
private struct CardView: View {
    let subtitle: String
    let timeText: String
    let actionLabel: String

    var body: some View {
        ZStack {
            // 🔸 카드 본체
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color.white)

            VStack(spacing: 0) {
                // 🔸 상단 브랜드 라인 (좌측 '온기') - 패딩 적용
                HStack(spacing: 6) {
                    Image(systemName: "heart.fill")  // 임시 테스트용
                        .resizable()
                        .renderingMode(.template)
                        .frame(width: 14, height: 14)
                        .foregroundStyle(ongiOrange)
                    Text("온기")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(ongiOrange)
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                // 🔸 중앙 본문 - 패딩 적용
                VStack(spacing: 8) {
                    Text(subtitle)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(ongiOrange)
                    Text(timeText)
                        .font(.system(size: 40, weight: .black))
                        .foregroundStyle(ongiOrange)
                }
                .padding(.top, 8)
                .padding(.horizontal, 16) // 중앙 부분에만 패딩

                Spacer(minLength: 0)

                // 🔸 하단 액션 바 - 패딩 없이 꽉 채움
                HStack(spacing: 0) {
                    Image(systemName: "phone")
                        .font(.system(size: 22, weight: .semibold))
                    Link(destination: URL(string: "fla://call?number=010-2141-0530")!) {
                        Text(actionLabel)
                            .font(.system(size: 30, weight: .heavy))
                    }
                }
                .foregroundColor(.white)
                .frame(height: 64)
                .frame(maxWidth: .infinity)       // 가로 꽉
                .background(ongiOrange)            // 전체 배경 주황
            }
        }
        .frame(height: 160)
        .padding(.horizontal, 6)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous)) // 전체 카드 모서리
    }
}