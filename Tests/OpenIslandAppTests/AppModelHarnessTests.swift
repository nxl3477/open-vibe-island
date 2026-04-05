import Testing
@testable import OpenIslandApp

@MainActor
struct AppModelHarnessTests {
    @Test
    func settingHarnessRuntimeMonitorPropagatesToOverlayCoordinator() {
        let model = AppModel()
        let monitor = HarnessRuntimeMonitor()

        model.harnessRuntimeMonitor = monitor

        #expect(model.overlay.harnessRuntimeMonitor === monitor)
    }
}
