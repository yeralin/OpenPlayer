//
//  SceneLifecycleTests.swift
//  MusicPlayerTests
//
//  Apps built with the iOS 27 SDK stop at launch (EXC_BREAKPOINT in
//  _UIApplicationEvaluateRuntimeIssueForNoSceneLifecycleAdoption) unless they
//  use the UIScene lifecycle. These tests run inside the launched app.
//

import SWRevealViewController
import XCTest
@testable import MusicPlayer

final class SceneLifecycleTests: XCTestCase {

    private var windowScene: UIWindowScene? {
        UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.first
    }

    func testInfoPlistDeclaresTheSceneDelegate() throws {
        let manifest = try XCTUnwrap(
            Bundle.main.object(forInfoDictionaryKey: "UIApplicationSceneManifest") as? [String: Any])
        let configurations = try XCTUnwrap(manifest["UISceneConfigurations"] as? [String: Any])
        let roles = try XCTUnwrap(configurations["UIWindowSceneSessionRoleApplication"] as? [[String: Any]])
        let configuration = try XCTUnwrap(roles.first)
        XCTAssertEqual(configuration["UISceneDelegateClassName"] as? String, "MusicPlayer.SceneDelegate")
        XCTAssertEqual(configuration["UISceneStoryboardFile"] as? String, "Main")
    }

    func testAppRunsInASceneWithTheStoryboardWindow() throws {
        let scene = try XCTUnwrap(windowScene, "the app has no window scene")
        let delegate = try XCTUnwrap(scene.delegate as? SceneDelegate, "the scene is not driven by SceneDelegate")
        let window = try XCTUnwrap(delegate.window, "the storyboard window was not attached")
        XCTAssertTrue(window.rootViewController is SWRevealViewController)
    }
}
