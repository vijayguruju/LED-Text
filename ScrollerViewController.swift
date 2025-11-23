//
//  ScrollerViewController.swift
//  LED Scroller
//
//  Created by Dinesh Sunder on 16/07/20.
//  Copyright © 2020 V2Apps. All rights reserved.
//

import UIKit
import AVFoundation
import ReplayKit
struct DeviceType {
    
    static let IPAD = UIDevice.current.userInterfaceIdiom == .pad
}

class ScrollerViewController: UIViewController {
    
    @IBOutlet weak var textLabel: MarqueeLabel!
    @IBOutlet weak var bgImageView: UIImageView!
    
    var scrollText = String()
    var speed = Float()
    var blink = Bool()
    var textSize = Double()
    var textColor = UIColor()
    var bgColor = UIColor()
    var holdScrolling = Bool()
    var label = MarqueeLabel()
    var timer = Timer()
    
    var blinkSpeed = Float()
    var blinkDensity = Float()
    var glowing = Bool()
    var mirroring = Bool()
    var eventType = 0
    var bgType = 0
    var textSizeSegment:UISegmentedControl?
    
    let recorder = RPScreenRecorder.shared()
    private var isRecording = false

    
   override func viewDidLoad() {
    super.viewDidLoad()
    
    let value = UIInterfaceOrientation.landscapeRight.rawValue
    UIDevice.current.setValue(value, forKey: "orientation")
    
//    /*  */
    textLabel.text = scrollText
    self.textLabel.trailingBuffer =  UIScreen.main.bounds.height
    textLabel.textAlignment = .right
    textLabel.animationDelay = 0
   
    textLabel.textAlignment = .center
    
    if bgType != 0 {
        
        bgImageView.image = .none
    }
    
    let gesture = UITapGestureRecognizer(target: self, action: #selector(tapped(sender:)))
    view.addGestureRecognizer(gesture)
    
//    label.pauseLabel()
//    startRecording()

    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        textLabel.textColor = label.textColor
        //textLabel.font = label.font
        setTextSize()
       // bgImageView.contentMode = .scaleToFill
        
        bgImageView.backgroundColor = self.bgColor
        if blink{
           startTimeBlinkAnimation(start: true)
        }
        if glowing{
            textLabel.layer.shadowOffset = CGSize(width: 1.0, height: 1.0)
            textLabel.layer.shadowOpacity = 2.0
            textLabel.layer.shadowRadius = 5.0
            textLabel.layer.shadowColor = textLabel.textColor.cgColor// UIColor.lightGray.cgColor
            textLabel.layer.masksToBounds = false
        }
        if mirroring{
            textLabel.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        if label.isPaused{
            print("Paused")
            stopScroll()
            let textWidth = textLabel.intrinsicContentSize.width
            print(textWidth)
            let screenWidth = UIScreen.main.bounds.width
            print(screenWidth)
            
            if screenWidth > textWidth{
                let widthDiff = screenWidth - textWidth
                textLabel.leadingBuffer = widthDiff / 2 + 20
            }
        }
        else{
            textLabel.speed = label.speed
            textLabel.type = label.type

            if self.eventType != 0{
                textLabel.leadingBuffer = textLabel.frame.maxX - 20
                let timeInterval = textLabel.animationDuration
                
                //timeInterval =  timeInterval / 60
                self.timer =  Timer.scheduledTimer(timeInterval: TimeInterval(timeInterval), target: self, selector: #selector(self.eventTimer), userInfo: nil, repeats: true)
            }
        }
    }
    
    //set text size
    func setTextSize() {
       var value = Double()
        switch textSizeSegment?.selectedSegmentIndex {
        case 0:
            value = DeviceType.IPAD ? 380 : 180
        case 1:
            value = DeviceType.IPAD ? 420 : 200
        case 2:
            value = DeviceType.IPAD ? 540 : 220
        default:
            return
        }
        print(value)
        textLabel.font = UIFont(name:label.font.fontName, size: CGFloat(textSize + value))
    }
    
    //stop scrolling
    func stopScroll() {
        textLabel.leadingBuffer = 50
        textLabel.pauseLabel()
        textLabel.restartLabel()
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return [.landscapeRight , .landscapeLeft]
    }

    override var shouldAutorotate: Bool {
        return true
    }
    override var prefersStatusBarHidden: Bool {
        return true
    }
    @objc func tapped(sender:UITapGestureRecognizer){
        self.timer.invalidate()
        if self.timer.isValid{
            print("hey  its valid")
        }
        //stopRecording()
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true, completion: nil)
        
    }
    
    func startTimeBlinkAnimation(start: Bool) {
        if start {
            textLabel.alpha = 1
            UIView.animate(withDuration: TimeInterval(self.blinkSpeed), delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                self.textLabel.alpha = CGFloat(self.blinkDensity)
            }, completion: nil)
        }
        else {
            textLabel.alpha = 1
            textLabel.layer.removeAllAnimations()
        }
    }
    
    //MARK:- event Timer
    @objc func eventTimer(){
        
        if textLabel.awayFromHome{
            print("Away")
            if self.eventType == 1{
                UIDevice.vibrate()
            }
            else if self.eventType == 2{
                self.toggleTorch(on: true)
                let deadlineTime = DispatchTime.now() + .milliseconds(90)
                DispatchQueue.main.asyncAfter(deadline: deadlineTime, execute: {
                    self.toggleTorch(on: true)
                })
            }
        }
        else {
            print("IN")
        }
        
        
    }
    
    
    //MARK:- Flash
       @objc func toggleTorch(on: Bool) {
           if let device = AVCaptureDevice.default(for: AVMediaType.video) {

               if (device.hasTorch) {
                   do {
                       try device.lockForConfiguration()
                       let torchOn = !device.isTorchActive
                       try device.setTorchModeOn(level: 1.0)
                       device.torchMode = torchOn ? AVCaptureDevice.TorchMode.on : AVCaptureDevice.TorchMode.off
                       device.unlockForConfiguration()
                   } catch {
                       print(error.localizedDescription)
                   }
               }
           }
       }

}

extension ScrollerViewController: RPPreviewViewControllerDelegate,RPScreenRecorderDelegate{
    
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        print("Scrooollllll")
        if !textLabel.isPaused{
        let timeInterval = textLabel.animationDuration
            self.timer.invalidate()
            if timer.isValid{
                print("VALLLLID")
            }
        self.timer =  Timer.scheduledTimer(timeInterval: TimeInterval(timeInterval), target: self, selector: #selector(self.eventTimer), userInfo: nil, repeats: true)
        }
        print("label height",textLabel.frame.height)
        textLabel.setNeedsLayout()
        
        if DeviceType.IPAD{
           self.textLabel.trailingBuffer =  UIScreen.main.bounds.width
        }
        else{
            self.textLabel.trailingBuffer =  UIScreen.main.bounds.height
        }
        var screenWidth = CGFloat()
           screenWidth = textLabel.trailingBuffer
           print(screenWidth)
            let textWidth = textLabel.intrinsicContentSize.width

           if screenWidth > textWidth{
                let widthDiff = screenWidth - textWidth
                textLabel.leadingBuffer = widthDiff / 2 + 10
            
        }
    }
    
    
    func startRecording() {
        
        
        guard recorder.isAvailable else {
            print("Recording is not available at this time.")
            return
        }
        
//        if micToggle.isOn {
//            rrecorder.isMicrophoneEnabled = true
//        } else {
//            recorder.isMicrophoneEnabled = false
//        }
        recorder.delegate = self
        recorder.startRecording{ [unowned self] (error) in
            
            
            guard error == nil else {
                print("There was an error starting the recording.")
                return
            }
            
            print("Started Recording Successfully")
           

                // 1. If the user chooses "Dont'Allow", the error message will print "The user declined application recording". Outside of that if an actual error occurs something else will print
                if let error = error {
                    print(error.localizedDescription)
                    print("The user choose Don't Allow")
                    return
                }

                // 2. Check the other 2 options
                if self.recorder.isMicrophoneEnabled {

                    print("The user choose Record Screen & Microphone")

                } else {
                    self.textLabel.unpauseLabel()

                   self.textLabel.restartLabel()
                   self.textLabel.type = .continuous
                    self.textLabel.speed = self.label.speed
                   // self.textLabel.type = self.label.type

                    if self.eventType != 0{
                        self.textLabel.leadingBuffer = self.textLabel.frame.maxX + 40
                        let timeInterval = self.textLabel.animationDuration
                        
                        //timeInterval =  timeInterval / 60
                        self.timer =  Timer.scheduledTimer(timeInterval: TimeInterval(timeInterval), target: self, selector: #selector(self.eventTimer), userInfo: nil, repeats: true)
                    }
                    self.textLabel.leadingBuffer = self.textLabel.frame.maxX + 20
                    print("The user choose Record Screen Only")
                }
            
            
            self.isRecording = true
            
            

        }
        
    }
    
    func stopRecording() {
        
        recorder.stopRecording { [unowned self] (preview, error) in
            print("Stopped recording")
            
            guard preview != nil else {
                print("Preview controller is not available.")
                return
            }
            
            let alert = UIAlertController(title: "Recording Finished", message: "Would you like to edit or delete your recording?", preferredStyle: .alert)
            
            let deleteAction = UIAlertAction(title: "Delete", style: .destructive, handler: { (action: UIAlertAction) in
                self.recorder.discardRecording(handler: { () -> Void in
                    print("Recording suffessfully deleted.")
                })
            })
            
            let editAction = UIAlertAction(title: "Edit", style: .default, handler: { (action: UIAlertAction) -> Void in
                preview?.previewControllerDelegate = self
                self.present(preview!, animated: true, completion: nil)
            })
            
            alert.addAction(editAction)
            alert.addAction(deleteAction)
            self.present(alert, animated: true, completion: nil)
            
            self.isRecording = false
            
            
        }
        
    }
    
    func previewControllerDidFinish(_ previewController: RPPreviewViewController) {
        dismiss(animated: true)
    }
    
    func screenRecorderDidChangeAvailability(_ screenRecorder: RPScreenRecorder){
        print("aaa,aaaaklallaalaallallalalalalalallalal")
        print(recorder.isAvailable)
        print(isRecording)// = false
    }
    
}
