//
//  ColourSelectionViewController.swift
//  LED Scroller
//
//  Created by Dinesh Sunder on 08/07/20.
//  Copyright © 2020 V2Apps. All rights reserved.
//



import UIKit

protocol ColorSelectionProtocol {
    func selectedColor(color:UIColor,input:String)
}
class ColourSelectionViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource {
    
    var delegate:ColorSelectionProtocol?
    var input = String()
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var bgView: UIView!
    /*let randomColorsPallet = [//Green
    0x94DDDC,
    0xAFD57B,
    0x4A4A4A,
    0x367D8A,
    0x00FFFF,
    0x40ff00,
    0xADFF2F,
    0x2E8B57,
    0x64B992,
    0x2E7556,
    0x2ECC71,
    0x006400,
    0x66CDAA,
    0x20B2AA,
    0x008080,
    0x3F9BB2,
    0x00CED1,
    0x5F9EA0,
    0x00FA9A,
    
    //Orange
    0xF2AA48,
    0xF7C233,
    0xF39B28,
    0xF7BA3F,
    0xF4D03F,
    0xFFA500,
    0xFF4500,
    
    //Red
    0xF0744A,
    0xC42B25,
    0xE74C3C,
    0xFF0000,
    
    //Blue
    0x41335D,
    0x5AA4DA,
    0x2B7FF7,
    0x2E4053,
    0x2E86C1,
    0x6495ED,
    0x00BFFF,
    0x0000FF,
    0x000080,
    0x4B0082,
    0x663399,
    0x7B68EE,
    
    //Pink
    0xC158E5,
    0x8331F4,
    0xbd9bb4,
    0xAF7AC5,
    0xD98880,
    0xFF69B4,
    0xFF1493,
    0xBA55D3,
    0xF08080,
    0xFFE4C4,
    0xBC8F8F,
    0x800000,
    
    //Others
    0x8D5421,
    0xA9A9A9,
    0x778899,
    0x7F8C8D,
    
    //Yellow
    0xFFFF00,
    ]
 */
    let randomColorsPallet = [ 0xFF0000,0xFFFFFF,0x00FFFF,0xC0C0C0,0x0000FF,0x808080,0x0000A0,0x000000,0xADD8E6,0xFFA500,0x800080,0xA52A2A,0xFFFF00 ,0x800000,0x00FF00,0x008000,0xFF00FF, 0x8080000, 0x242424]

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        collectionView.dataSource  = self
        collectionView.delegate = self
        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "ColourCell")
        
//        let gesture = UITapGestureRecognizer(target: self, action: #selector(tapped(sender:)))
//        view.addGestureRecognizer(gesture)

    }
    
    @objc func tapped(sender:UITapGestureRecognizer){
        //self.dismiss(animated: true, completion: nil)
        
    }
    //MARK:- Collection View
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return randomColorsPallet.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell:UICollectionViewCell = collectionView.dequeueReusableCell(withReuseIdentifier: "ColourCell", for: indexPath)
        let colorStr = randomColorsPallet[indexPath.item]
//       let st = String(format:"#%02X", colorStr)
//       cell.textLabel?.text = String(st)
       
       let backgroundColor = UIColor(rgbHex: colorStr)
      // cell.textLabel?.textColor = UIColor.determineTextColor(for: backgroundColor)
       cell.backgroundColor = backgroundColor
        cell.layer.borderColor = UIColor.gray.cgColor
        cell.layer.borderWidth = 0.5
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if self.delegate != nil{
            let colorStr = randomColorsPallet[indexPath.item]
            let backgroundColor = UIColor(rgbHex: colorStr)
            self.delegate?.selectedColor(color: backgroundColor, input: self.input)
            self.dismiss(animated: true, completion: nil)
        }
    }
}

extension UIColor {
    convenience init(red: Int, green: Int, blue: Int) {
        assert(red >= 0 && red <= 255, "Invalid red component")
        assert(green >= 0 && green <= 255, "Invalid green component")
        assert(blue >= 0 && blue <= 255, "Invalid blue component")
        
        self.init(red: CGFloat(red) / 255.0, green: CGFloat(green) / 255.0, blue: CGFloat(blue) / 255.0, alpha: 1.0)
    }
    
    convenience init(rgbHex: Int) {
        self.init(red:(rgbHex >> 16) & 0xff, green:(rgbHex >> 8) & 0xff, blue:rgbHex & 0xff)
    }
    
    static func determineTextColor(for backgroundColor: UIColor) -> UIColor {
        var H: CGFloat = 0, S: CGFloat = 0, B: CGFloat = 0, A: CGFloat = 0, white: CGFloat = 0
        backgroundColor.getHue(&H, saturation: &S, brightness: &B, alpha: &A)
        backgroundColor.getWhite(&white, alpha: &A)
        return (white <= 0.5 || B <= 0.5) ? UIColor.white : UIColor(rgbHex: 0x333333)
    }
}
