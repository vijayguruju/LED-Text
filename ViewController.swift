//
//  ViewController.swift
//  LED Scroller
//
//  Created by Dinesh Sunder on 01/07/20.
//  Copyright © 2020 V2Apps. All rights reserved.


import UIKit
import AudioToolbox
import AVFoundation

struct FontFamily {
    static let kStar = "Queer"
    static let kSquare =  "AdvancedLEDBoard-7"
    static let kRound = "Gas"
    static let kHeart = "Lovelica"
    static let kGeorgia = "Georgia"
    static let kGeorgiaItalic = "Georgia-Italic"
    static let kGeorgiaBold = "Georgia-Bold"
    static let kDidot = "Didot"
    static let kDidotItalic = "Didot-Italic"
    static let kDidotBold = "Didot-Bold"
    static let kGaramond = "Garamond"
    static let kCalibri = "Calibri"
    static let kCambria = "Cambria"

}

class ViewController: UIViewController {
    
    @IBOutlet weak var inputTextview: UITextView!
    @IBOutlet weak var textLabel: MarqueeLabel!
    @IBOutlet weak var textColorButton: UIButton!
    @IBOutlet weak var bgColourButton: UIButton!
    @IBOutlet weak var bgImage: UIImageView!
    @IBOutlet weak var rightButton: UIButton!
    @IBOutlet weak var leftButton: UIButton!
    @IBOutlet weak var stopButton: UIButton!
    @IBOutlet weak var speedSlider: UISlider!
    @IBOutlet weak var blinkSwitch: UISwitch!
    @IBOutlet weak var scrollView: UIScrollView!
    
    @IBOutlet weak var stopBtnBaseView: UIView!
    @IBOutlet weak var startButton: UIButton!
    
    @IBOutlet weak var textDirectionView: UIView!
    @IBOutlet weak var colorView: UIView!
    @IBOutlet weak var sizeView: UIView!
    @IBOutlet weak var speedView: UIView!
    @IBOutlet weak var blinkView: UIView!
    @IBOutlet weak var glowingSwitch: UISwitch!
    @IBOutlet weak var blinkSpeedSlider: UISlider!
    @IBOutlet weak var blinkDensitySlider: UISlider!
    @IBOutlet weak var mirroringSwitch: UISwitch!
    @IBOutlet weak var eventSegment: UISegmentedControl!
    @IBOutlet weak var textBrightnessSlider: UISlider!
    @IBOutlet weak var backgroundBrightnessSlider: UISlider!
    
    var blinkSpeed:CGFloat = 0
    var blinkDensity:CGFloat = 0
    
    var hue :CGFloat = 0
    var saturation :CGFloat = 0
    var brightness : CGFloat = 0
    var alpha :CGFloat = 0
    
    var bgHue :CGFloat = 0
    var bgSaturation :CGFloat = 0
    var bgBrightness : CGFloat = 0
    var bgAlpha :CGFloat = 0
    
    @IBOutlet weak var bgTypeSegment: UISegmentedControl!
    @IBOutlet weak var textShapeView: UIView!
    
    @IBOutlet weak var textSizeSegment: UISegmentedControl!
    @IBOutlet weak var textShapeSegment: UISegmentedControl!
    @IBOutlet weak var textFontButton: UIButton!
    @IBOutlet weak var textShapeLabel: UILabel!
    @IBOutlet weak var textFontLabel: UILabel!
    
    var selectedFontShape = FontFamily.kRound
    var selectedFontNormal = FontFamily.kCalibri
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
       // starttextLabelAnimation()
        
        textLabel.text = inputTextview.text
        textLabel.holdScrolling = false
        textLabel.type = .continuous
        self.textLabel.leadingBuffer =  50
        self.textLabel.trailingBuffer =  UIScreen.main.bounds.width
        
        textLabel.textAlignment = .right
        textLabel.animationDelay = 0
        textLabel.speed = .rate(220)
        
        speedSlider.value = 220
        leftButton.setImage(UIImage(named: "left_gradient"), for: .normal)

        
        //Text view layout
        inputTextview.layer.cornerRadius = 10
        inputTextview.layer.borderColor =  UIColor.gray.cgColor//UIColor.init(red: 0, green: 255, blue: 255).cgColor//  .init(rgbHex: 00FFFF).cgColor
        inputTextview.layer.borderWidth = 1.0
        inputTextview.layer.masksToBounds = false
        
//        scrollView.layer.cornerRadius = 10
//        scrollView.layer.borderColor = UIColor.init(red: 0, green: 255, blue: 255).cgColor
//        scrollView.layer.borderWidth = 1.0
        
        
        textColorButton.layer.cornerRadius = textColorButton.frame.height / 2//10
        textColorButton.layer.borderColor = UIColor.gray.cgColor //UIColor.init(red: 0, green: 255, blue: 255).cgColor
        textColorButton.layer.borderWidth = 1.0
        textColorButton.layer.masksToBounds = false
        
        bgColourButton.layer.cornerRadius = bgColourButton.frame.height / 2
        bgColourButton.layer.borderColor = UIColor.gray.cgColor
        bgColourButton.layer.borderWidth = 1.0
        bgColourButton.layer.masksToBounds = false
        
        stopButton.layer.cornerRadius = stopButton.frame.height / 2
        stopButton.layer.borderColor = UIColor.gray.cgColor
        stopButton.layer.borderWidth = 1.0
        stopButton.layer.masksToBounds = false
        

        //views Layout
        
        textDirectionView.layer.cornerRadius = 10
        colorView.layer.cornerRadius = 10
        sizeView.layer.cornerRadius = 10
        speedView.layer.cornerRadius = 10
        blinkView.layer.cornerRadius = 10
        textShapeView.layer.cornerRadius = 10

        
        stopButton.setTitleColor(.gray, for: .normal)
        textColorButton.setTitleColor(.gray, for: .normal)
        bgColourButton.setTitleColor(.gray, for: .normal)

//        sizeStepper.setDecrementImage(UIImage(named: "minus_led"), for: .normal)
//        sizeStepper.setIncrementImage(UIImage(named: "plus_led"), for: .normal)
//        sizeStepper.tintColor = .gray
//        sizeStepper.backgroundColor = .black
//        sizeStepper.layer.cornerRadius = 5
 
        let titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black ]
        textSizeSegment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.gray ], for: .normal)
        textSizeSegment.setTitleTextAttributes(titleTextAttributes, for: .selected)
        eventSegment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.gray ], for: .normal)
        eventSegment.setTitleTextAttributes(titleTextAttributes, for: .selected)
        textShapeSegment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.gray ], for: .normal)
        textShapeSegment.setTitleTextAttributes(titleTextAttributes, for: .selected)
        bgTypeSegment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.gray ], for: .normal)
        bgTypeSegment.setTitleTextAttributes(titleTextAttributes, for: .selected)

        
        
        blinkSwitch.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        speedSlider.setThumbImage(UIImage(named: "circle_round"), for: .normal)
        glowingSwitch.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        mirroringSwitch.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)

        blinkSpeedSlider.setThumbImage(UIImage(named: "circle_round"), for: .normal)
        blinkDensitySlider.setThumbImage(UIImage(named: "circle_round"), for: .normal)
        
        textBrightnessSlider.setThumbImage(UIImage(named: "circle_round"), for: .normal)
        backgroundBrightnessSlider.setThumbImage(UIImage(named: "circle_round"), for: .normal)


        //Blink Controll
        blinkSpeedSlider.isUserInteractionEnabled = false
        blinkDensitySlider.isUserInteractionEnabled = false
        blinkSpeedSlider.alpha = 0.5
        blinkDensitySlider.alpha = 0.5
        
        self.blinkDensity = 0.5
        self.blinkSpeed = 0.5
        
        blinkDensitySlider.value = Float(self.blinkDensity)
        blinkSpeedSlider.value = Float(self.blinkSpeed)
        
        eventSegment.tintColor = .cyan
       
        
        textLabel.textColor.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
        print(brightness)
        bgImage.backgroundColor?.getHue(&bgHue, saturation: &bgSaturation, brightness: &bgBrightness, alpha: &bgAlpha)

        textBrightnessSlider.value = Float(brightness)
        backgroundBrightnessSlider.value = Float(bgBrightness)
        
       //textLabel.font = UIFont.italicSystemFont(ofSize: 20)
       // let myDateObject = NSDate(dateString:"2020-09-22T09:45:41.541Z")
        //print(convertDateFormater(date: "2020-09-22T09:45:41.541Z"))
        
        for family: String in UIFont.familyNames {
            print("\(family)")
            for names: String in UIFont.fontNames(forFamilyName: family) {
                print("== \(names)")
            }
        }
        textFontButton.layer.borderColor = UIColor.gray.cgColor
        textFontButton.layer.borderWidth = 0.5
        textFontButton.layer.cornerRadius =  10
        self.textFontButton.setTitle("  \(FontFamily.kCalibri)  ", for: .normal)
        self.textShapeSegment.alpha = 1.0
        self.textFontButton.alpha = 0.5
        self.textFontLabel.alpha = 0.5
        
        var x = ["aa", "bb"]
        print(x[1] + "aa")
            

    }
    
    override func viewDidAppear(_ animated: Bool) {
//        let value = UIInterfaceOrientation.portrait.rawValue
//        UIDevice.current.setValue(value, forKey: "orientation")
       // self.stopButtonAction(UIButton.self)
//        textLabel.pauseLabel()
//        textLabel.restartLabel()

    }
//    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
//           return .portrait
//    }

    override var shouldAutorotate: Bool {
           return true
    }
    
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        
        if DeviceType.IPAD{
            self.textLabel.trailingBuffer =  UIScreen.main.bounds.width
        }
        else{
            self.textLabel.trailingBuffer =  UIScreen.main.bounds.height
        }
        
        if textLabel.isPaused{
            textLabel.leadingBuffer = 20
            textLabel.pauseLabel()
            textLabel.restartLabel()
            textLabel.textAlignment = .center
            textLabel.type = .continuous
            let textWidth = textLabel.intrinsicContentSize.width
            print(textWidth)
            var screenWidth = CGFloat()
            screenWidth = textLabel.trailingBuffer
            print(screenWidth)
         
            if screenWidth > textWidth{
                 let widthDiff = screenWidth - textWidth
                 textLabel.leadingBuffer = widthDiff / 2 + 10
            }
            print("******",textLabel.center.y)
        }
        textLabel.setNeedsLayout()

        if UIDevice.current.orientation.isLandscape{
            print(UIScreen.main.bounds.width)
            
        }
        else{
        
        }
    }
    //MARK:- Text Colour
    @IBAction func textColourBtnAction(_ sender: Any) {
        let colourVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ColourSelectionViewController") as! ColourSelectionViewController
        colourVC.delegate = self
        colourVC.input = "textColor"
        colourVC.modalPresentationStyle = .overFullScreen
        self.present(colourVC, animated: true, completion: nil)
    }
    //MARK:- Background colour
    @IBAction func bgColourBtnAction(_ sender: Any) {
        let colourVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ColourSelectionViewController") as! ColourSelectionViewController
        colourVC.delegate = self
        colourVC.input = "bgColor"
        colourVC.modalPresentationStyle = .overFullScreen
        self.present(colourVC, animated: true, completion: nil)
    }
    
   
    //MARK:- Right scroll
    @IBAction func rightButtonAction(_ sender: Any) {
        
        if !self.mirroringSwitch.isOn{
            textLabel.transform = CGAffineTransform(scaleX: 1, y: 1)
        }

        textLabel.type = .continuousReverse
        textLabel.unpauseLabel()
        textLabel.restartLabel()
        rightButton.setImage(UIImage(named: "right_gradient"), for: .normal)
        leftButton.setImage(UIImage(named: "left_plain"), for: .normal)
        stopButton.layer.borderColor = UIColor.gray.cgColor
        stopButton.setTitleColor(UIColor.gray, for: .normal)

    }
    
    //MARK:- Left scroll
    @IBAction func leftButtonAction(_ sender: Any) {
        if !self.mirroringSwitch.isOn{
            textLabel.transform = CGAffineTransform(scaleX: 1, y: 1)
        }
        textLabel.type = .continuous
        textLabel.unpauseLabel()
        textLabel.restartLabel()
        leftButton.setImage(UIImage(named: "left_gradient"), for: .normal)
        rightButton.setImage(UIImage(named: "right_plain"), for: .normal)
        stopButton.layer.borderColor = UIColor.gray.cgColor
        stopButton.setTitleColor(UIColor.gray, for: .normal)


    }
    //MARK:- Stop scroll
    @IBAction func stopButtonAction(_ sender: Any) {
        textLabel.leadingBuffer = 20
        textLabel.pauseLabel()
        textLabel.restartLabel()
        //textLabel.labelize = true
        textLabel.textAlignment = .center
       // textLabel.holdScrolling = true
        textLabel.type = .continuous
        let textWidth = textLabel.intrinsicContentSize.width
        print(textWidth)
        var screenWidth = CGFloat()
         screenWidth = UIScreen.main.bounds.width
        print(screenWidth)
        
        if screenWidth > textWidth{
            let widthDiff = screenWidth - textWidth
            textLabel.leadingBuffer = widthDiff / 2 + 10
            
        }
       // textLabel.center.y = bgImage.center.y
        //stopBtnBaseView.gradientButton("STOP", startColor: UIColor.init(red: 0, green: 255, blue: 255), endColor:UIColor.init(red: 200, green: 34, blue: 255))
        stopButton.layer.borderColor = UIColor.white.cgColor//UIColor.init(red: 0, green: 255, blue: 255).cgColor
        stopButton.setTitleColor(UIColor.init(red: 0, green: 255, blue: 255), for: .normal)
        rightButton.setImage(UIImage(named: "right_plain"), for: .normal)
        leftButton.setImage(UIImage(named: "left_plain"), for: .normal)

    }
  
    //MARK:- Start scroll display
    @IBAction func startBtnAction(_ sender: Any) {
        
        let scrolVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ScrollerViewController") as! ScrollerViewController
        scrolVC.modalPresentationStyle = .overFullScreen
        scrolVC.scrollText = textLabel.text ?? ""
        scrolVC.speed = self.speedSlider.value
        scrolVC.textSize = (textSizeSegment.selectedSegmentIndex == 0 ? -30 : Double(self.textLabel.font.pointSize))
        scrolVC.blink = blinkSwitch.isOn
        scrolVC.label = self.textLabel
        scrolVC.textColor = self.textLabel.textColor
        scrolVC.bgColor = self.bgImage.backgroundColor!
        
        scrolVC.glowing = self.glowingSwitch.isOn
        scrolVC.blinkDensity = Float(self.blinkDensity)
        scrolVC.blinkSpeed = Float(self.blinkSpeed)
        scrolVC.mirroring = self.mirroringSwitch.isOn
        scrolVC.eventType = self.eventSegment.selectedSegmentIndex
        scrolVC.bgType = self.bgTypeSegment.selectedSegmentIndex
        scrolVC.textSizeSegment = self.textSizeSegment
        //scrolVC.label.holdScrolling = textLabel.holdScrolling
       // scrolVC.modalPresentationStyle = .pageSheet
        self.present(scrolVC, animated: false, completion: nil)
        //self.navigationController?.show(scrolVC, sender: self)
    }
    //MARK:- Scroll Speed
    @IBAction func speedSliderAcion(_ sender: UISlider) {
       // if sender.value > 10{
        textLabel.speed = .rate(CGFloat(sender.value))
        
        //}
    }
    //MARK:- Blink
    @IBAction func blinkSwitchAction(_ sender: UISwitch) {
        startTimeBlinkAnimation(start: sender.isOn)
    }
    
    func startTimeBlinkAnimation(start: Bool) {
        if start {
            blinkSpeedSlider.isUserInteractionEnabled = true
            blinkDensitySlider.isUserInteractionEnabled = true
            blinkSpeedSlider.alpha = 1.0
            blinkDensitySlider.alpha = 1.0

            textLabel.alpha = 1
            UIView.animate(withDuration: TimeInterval(self.blinkSpeed), delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                self.textLabel.alpha = self.blinkDensity
            }, completion: nil)
        }
        else {
            textLabel.alpha = 1
            textLabel.layer.removeAllAnimations()
            blinkSpeedSlider.isUserInteractionEnabled = false
            blinkDensitySlider.isUserInteractionEnabled = false
            blinkSpeedSlider.alpha = 0.5
            blinkDensitySlider.alpha = 0.5


        }
    }
    
    //MARK:- Text Size
//    @IBAction func sizeStepperAction(_ sender: UIStepper) {
//
//        print(sender.value)
//        textLabel.font =  UIFont(name: textLabel.font.fontName , size: CGFloat(sender.value))
//        if textLabel.isPaused{
//            stopButtonAction(UIButton.self)
//        }
//    }
    
    
    @IBAction func sizeSegmentAction(_ sender: UISegmentedControl) {
        
        let fontType = self.bgTypeSegment.selectedSegmentIndex == 0 ? selectedFontShape : selectedFontNormal
        var fontSizeSmall = CGFloat(30)
        var fontSizeMedium = CGFloat(60)
        var fontSizeLarge = CGFloat(100)

        if fontType == FontFamily.kSquare{
            fontSizeSmall -= 10
            fontSizeMedium -= 30
            fontSizeLarge -= 40
        }
        switch sender.selectedSegmentIndex {
        case 0:
            textLabel.font = UIFont(name: fontType, size: fontSizeSmall)
        case 1:
            textLabel.font = UIFont(name: fontType, size: fontSizeMedium)

        case 2:
            textLabel.font = UIFont(name: fontType, size: fontSizeLarge)

        default:
            return
        }
        
        if textLabel.isPaused{
            stopButtonAction(UIButton.self)
        }
    }
    
    //MARK:- Glow
    @IBAction func glowingSwitchAction(_ sender: UISwitch) {
        if sender.isOn{
            textLabel.layer.shadowOffset = CGSize(width: 1.0, height: 1.0)
            textLabel.layer.shadowOpacity = 2.0
            textLabel.layer.shadowRadius = 3.0
            textLabel.layer.shadowColor = textLabel.textColor.cgColor// UIColor.lightGray.cgColor
            textLabel.layer.masksToBounds = false
        }else{
            textLabel.layer.shadowOffset = CGSize(width: 0.0, height: 0.0)
           textLabel.layer.shadowOpacity = 1.0
           textLabel.layer.shadowRadius = 0.0
           textLabel.layer.shadowColor = textLabel.textColor.cgColor// UIColor.lightGray.cgColor

           textLabel.layer.masksToBounds = false
        }
        
    }
    //MARK:- Blink speed
    @IBAction func blinkSpeedSliderAction(_ sender: UISlider) {
        
        textLabel.alpha = 1
        self.blinkSpeed = CGFloat(2 - TimeInterval(sender.value))
        UIView.animate(withDuration: 2 - TimeInterval(sender.value) , delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
            self.textLabel.alpha = 0
        }, completion: nil)
        
    }
    //MARK:- Blink Density
    @IBAction func blinkDensitySliderAction(_ sender: UISlider) {
        textLabel.alpha = 1
        
        UIView.animate(withDuration: TimeInterval(self.blinkSpeed), delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
            self.blinkDensity = CGFloat(1 - sender.value)
            self.textLabel.alpha = self.blinkDensity
        }, completion: nil)
    }
    //MARK:- Mirroring
    @IBAction func mirrorSwitchAction(_ sender: UISwitch) {
        //mirror
        if sender.isOn{
            textLabel.transform = CGAffineTransform(scaleX: -1, y: 1)
            textLabel.type = .continuousReverse
        }
        else{
            textLabel.transform = CGAffineTransform(scaleX: 1, y: 1)
            textLabel.type = .continuous
        }
    }
    //MARK:- Finish Event
    @IBAction func eventSegmentAction(_ sender: UISegmentedControl) {
        
    }
    
    //MARK:- Text Brightness
    @IBAction func textBrightnessSliderAction(_ sender: UISlider) {
            
        textLabel.textColor = UIColor.init(hue: hue, saturation:saturation , brightness: CGFloat(sender.value), alpha: alpha)
    }
    //MARK:- Background brightness
    @IBAction func backgroundBrightnessSliderAction(_ sender: UISlider) {
        bgImage.backgroundColor = UIColor.init(hue: bgHue, saturation: bgSaturation, brightness: CGFloat(sender.value), alpha: bgAlpha)

    }
    
    @IBAction func textShapeSegment(_ sender: UISegmentedControl) {
        
        switch sender.selectedSegmentIndex {
        case 0:
            print("round")
           // bgImage.image = UIImage(named: "round_bg")
            textLabel.font = UIFont(name: FontFamily.kRound, size: 60)
            selectedFontShape = textLabel.font.familyName
            self.sizeSegmentAction(self.textSizeSegment)
        case 1:
            print("star")
            //bgImage.image = UIImage(named: "star_bg")
            textLabel.font = UIFont(name: FontFamily.kStar, size: 60)
            selectedFontShape = textLabel.font.familyName

            self.sizeSegmentAction(self.textSizeSegment)

        case 2:
            print("heart")
            //bgImage.image = UIImage(named: "heart_bg")
            textLabel.font = UIFont(name: FontFamily.kHeart, size: 60)
            selectedFontShape = textLabel.font.familyName

            self.sizeSegmentAction(self.textSizeSegment)

        case 3:
            print("square")
            //bgImage.image = UIImage(named: "square_bg")
            textLabel.font = UIFont(name: FontFamily.kSquare, size: 40)
            selectedFontShape = textLabel.font.familyName

            self.sizeSegmentAction(self.textSizeSegment)

        default:
            return
        }
        
    }
    //MARK:- Background type
    @IBAction func bgTypeSegmentAction(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0 {
           self.selectedFontNormal = textLabel.font.familyName

            self.bgImage.image = UIImage(named: "LED_background")
            self.sizeSegmentAction(self.textSizeSegment)
            self.textShapeSegment.isEnabled = true
            self.textFontButton.isEnabled = false
            self.textShapeSegment.alpha = 1.0
            self.textFontButton.alpha = 0.5
            self.textShapeLabel.alpha = 1.0
            self.textFontLabel.alpha = 0.5



        }
        else{
            self.selectedFontShape = textLabel.font.familyName

            self.bgImage.image = .none
            self.textShapeSegment.isEnabled = false
            self.textFontButton.isEnabled = true
            self.textShapeSegment.alpha = 0.2
            self.textFontButton.alpha = 1.0
            self.textShapeLabel.alpha = 0.5
            self.textFontLabel.alpha = 1.0


            self.sizeSegmentAction(self.textSizeSegment)

           // self.textLabel.font = UIFont(name: selectedFont, size: textLabel.font.pointSize)
        }
        
    }
    //MARK:- Text Font
    @IBAction func textFontBtnAction(_ sender: Any) {
        let pickerVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(identifier: "PickerViewController") as! PickerViewController
        pickerVC.modalPresentationStyle = .overFullScreen
        pickerVC.delegate = self
        self.present(pickerVC, animated: true, completion: nil)
    }
    
    func setPlainFont(){
        
    }
}

extension ViewController: UITextViewDelegate,ColorSelectionProtocol,PickerViewProtocol{
    
    func selectedColor(color: UIColor, input: String) {
        if input == "textColor" {
            textLabel.textColor = color
            textLabel.textColor.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
            print(brightness)
            textBrightnessSlider.value = Float(brightness)
            if self.glowingSwitch.isOn{
                glowingSwitchAction(self.glowingSwitch)
            }
        }
        else{
            bgImage.backgroundColor = color
            bgImage.backgroundColor?.getHue(&bgHue, saturation: &bgSaturation, brightness: &bgBrightness, alpha: &bgAlpha)
            backgroundBrightnessSlider.value = Float(bgBrightness)

        }
    }
    
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        textLabel.text = inputTextview.text
        let textWidth = textLabel.intrinsicContentSize.width
        print(textWidth)
        let screenWidth = UIScreen.main.bounds.width
        print(screenWidth)
        
       // let widthDiff = screenWidth - textWidth
        if screenWidth > textWidth{
           // textLabel.leadingBuffer = widthDiff / 2 + 10
            if textLabel.isPaused{
                stopButtonAction(UIButton.self)
            }
        }
        if text == "\n"{
            inputTextview.resignFirstResponder()
            return false
        }
        else{
            textLabel.textAlignment = .center
            textLabel.restartLabel()
            return true
        }
    }
    
    func pickedValue(value: String) {
        textFontButton.setTitle("  \(value)  ", for: .normal)
        //textLabel.font = UIFont(name: value, size: 40)
        self.selectedFontNormal = value
        self.sizeSegmentAction(self.textSizeSegment)

        if textLabel.isPaused{
            stopButtonAction(UIButton.self)
        }
    }
    
     
    
}
extension UIDevice {
    static func vibrate() {
        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
    }
}


extension NSDate
{
    
  convenience  init(dateString:String) {
        let dateStringFormatter = DateFormatter()
        dateStringFormatter.dateFormat = "yyyyMMdd"
        dateStringFormatter.locale = NSLocale(localeIdentifier: "fr_CH_POSIX") as Locale
        let d = dateStringFormatter.date(from: dateString)!
        self.init(timeInterval:0, since:d)
    }
}

