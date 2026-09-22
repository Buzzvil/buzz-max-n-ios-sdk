// swift-tools-version:5.7
import PackageDescription

// BuzzMaxN Swift Package — 벤더(ADXLibrary_iOS_Release) SPM 미러 (자동 생성: deploy-max-n).
//
// 제품 구성을 벤더와 1:1 로 맞춘다:
//   벤더  ADXLibrary(=standardSupport) · ADXLibrary-Native · ADXLibrary-Rewarded
//   우리  BuzzMaxN(=StandardSupport)   · BuzzMaxN-Native   · BuzzMaxN-Rewarded
//
// 래퍼 바이너리는 하나뿐이고 support 타깃이 그것을 공유한다 — 벤더가 광고
// 클래스를 ADXLibrary-Core 하나에 담고 티어별 support 타깃이 어댑터만 달리
// 무는 것과 같은 성질이다. 그래서 어느 제품을 골라도 BuzzMaxNRewardedAd 를
// 포함한 전 클래스가 존재한다.
//
// 벤더 rewardedSupport 는 standardSupport 만 딛는다(추가분 0) — CocoaPods 의
// Rewarded ⊃ Standard 와 같은 관계이며 여기서도 그대로 미러한다.
//
// 주의: 벤더 SPM 은 서드파티 SDK 를 exact 로 못박는다. 소비자가 같은 SDK 를
// 다른 버전으로 쓰면 resolve 가 실패한다.

let package = Package(
    name: "BuzzMaxN",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "BuzzMaxN", targets: ["BuzzMaxNStandardSupport"]),
        .library(name: "BuzzMaxN-Native", targets: ["BuzzMaxNNativeSupport"]),
        .library(name: "BuzzMaxN-Rewarded", targets: ["BuzzMaxNRewardedSupport"]),
    ],
    dependencies: [
        .package(url: "https://github.com/adxcorp/ADXLibrary_iOS_Release.git", exact: "2.9.0"),
    ],
    targets: [
        .target(
            name: "BuzzMaxNNativeSupport",
            dependencies: [
                "BuzzMaxN",
                .product(name: "ADXLibrary-Native", package: "ADXLibrary_iOS_Release"),
            ],
            path: "spm/BuzzMaxNNativeSupport"
        ),
        .target(
            name: "BuzzMaxNStandardSupport",
            dependencies: [
                "BuzzMaxNNativeSupport",
                .product(name: "ADXLibrary", package: "ADXLibrary_iOS_Release"),
            ],
            path: "spm/BuzzMaxNStandardSupport"
        ),
        .target(
            name: "BuzzMaxNRewardedSupport",
            dependencies: [
                "BuzzMaxNStandardSupport",
                .product(name: "ADXLibrary-Rewarded", package: "ADXLibrary_iOS_Release"),
            ],
            path: "spm/BuzzMaxNRewardedSupport"
        ),
        .binaryTarget(name: "BuzzMaxN", url: "https://storage.googleapis.com/buzzvil-client-app/buzz-max-ios/BuzzMaxN/1.0.0/BuzzMaxN-1.0.0.xcframework.zip", checksum: "73382aa009b5c5d114c9be5ac9dea1001fd8d92f0badcf4b9e574eb5d4165cf0")
    ]
)
