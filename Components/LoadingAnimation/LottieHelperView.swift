//
//  LottieHelperView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import SwiftUI
import Lottie

//MARK: - View

struct LottieHelperView: View {
    let filename: String
    var contentMode: UIView.ContentMode = .scaleAspectFit
    var playloopMode: LottieLoopMode
    var onDidFinish: (() -> Void)? = nil
    var body: some View {
        LottieView(animation: .named(filename))
            .configure({ lottieAnimationView in
                lottieAnimationView.contentMode = contentMode
            })
            .playbackMode(.playing(.toProgress(1, loopMode: playloopMode)))
            .animationDidFinish { completed in
                if completed {
                    onDidFinish?()
                }
            }
    }
}

//MARK: - Preview

#Preview {
    LottieHelperView(
        filename: "livechatbot",
        playloopMode: .autoReverse
    )
}
