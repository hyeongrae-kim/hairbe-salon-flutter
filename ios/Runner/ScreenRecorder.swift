import ReplayKit
import UIKit

class ScreenRecorder: NSObject, RPScreenRecorderDelegate, RPPreviewViewControllerDelegate {
    private var isRecording = false
    
    func startRecording() {
        guard !isRecording else { return }
        
        let recorder = RPScreenRecorder.shared()
        recorder.isMicrophoneEnabled = false
        recorder.startRecording { (error) in
            if let error = error {
                print("Failed to start recording: \(error.localizedDescription)")
            } else {
                self.isRecording = true
                print("Started recording successfully")
            }
        }
    }
    
    func stopRecording() {
        guard isRecording else { return }
        
        let recorder = RPScreenRecorder.shared()
        recorder.stopRecording { (preview, error) in
            if let error = error {
                print("Failed to stop recording: \(error.localizedDescription)")
            } else {
                self.isRecording = false
                print("Stopped recording successfully")
                
                if let preview = preview {
                    self.saveRecording(previewController: preview)
                }
            }
        }
    }
    
    private func saveRecording(previewController: RPPreviewViewController) {
        previewController.previewControllerDelegate = self
        if let rootViewController = UIApplication.shared.keyWindow?.rootViewController {
            previewController.modalPresentationStyle = .popover
            if let popoverPresentationController = previewController.popoverPresentationController {
                popoverPresentationController.sourceView = rootViewController.view
                popoverPresentationController.sourceRect = CGRect(x: rootViewController.view.bounds.midX, y: rootViewController.view.bounds.midY, width: 0, height: 0)
                popoverPresentationController.permittedArrowDirections = []
            }
            rootViewController.present(previewController, animated: true, completion: nil)
        }
    }
    
    // RPPreviewViewControllerDelegate method
    func previewControllerDidFinish(_ previewController: RPPreviewViewController) {
        previewController.dismiss(animated: true, completion: nil)
    }
    
    func previewController(_ previewController: RPPreviewViewController, didFinishWithActivityTypes activityTypes: [UIActivity.ActivityType]) {
        if activityTypes.contains(.saveToCameraRoll) {
            print("Recording saved to camera roll")
        }
    }
}
