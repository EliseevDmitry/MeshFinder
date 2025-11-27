//
//  LoadingAnimationView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI
import Lottie

//MARK: - View

struct LoadingAnimationView: View {
    var body: some View {
        ZStack{
            Const.background
            animationBlock
        }
        .ignoresSafeArea()
        .dynamicTypeSize(.xSmall ... .xLarge)
    }
}

//MARK: - Constants & Private helpers

extension LoadingAnimationView {
    enum Const {
        static let background: Color = Color.green.opacity(0.2)
        static let stackVspacing: CGFloat = 50
        static let animationName = "livechatbot"
        static let animationFrameH: CGFloat = 300
        static let progressColor: Color = .cyan
    }
    
    private var animationBlock: some View {
        VStack(spacing: Const.stackVspacing) {
            LottieHelperView(
                filename: Const.animationName,
                playloopMode: .autoReverse
            )
            .frame(maxWidth: .infinity)
            .frame(height: Const.animationFrameH)
            ProgressView()
                .tint(Const.progressColor)
        }
    }
}

//MARK: - Preview

#Preview {
    LoadingAnimationView()
}
