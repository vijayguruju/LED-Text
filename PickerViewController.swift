//
//  PickerViewController.swift
//  LED Scroller
//
//  Created by Dinesh Sunder on 21/10/20.
//  Copyright © 2020 V2Apps. All rights reserved.
//

import UIKit

protocol PickerViewProtocol {
    func pickedValue(value:String)
}

class PickerViewController: UIViewController,UIPickerViewDelegate,UIPickerViewDataSource {
    
    var delegate :PickerViewProtocol?
    var pickerData = [FontFamily.kCalibri,FontFamily.kDidot,FontFamily.kGaramond,FontFamily.kGeorgia,FontFamily.kCambria]
    var selectectValue = ""
    @IBOutlet weak var pickerView: UIPickerView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        pickerView.delegate = self
        pickerView.dataSource = self
        // Do any additional setup after loading the view.
       pickerData =  pickerData.sorted()
    }
    
    @IBAction func doneBtnClicked(_ sender: Any) {
        self.delegate?.pickedValue(value: selectectValue)
        self.dismiss(animated: true, completion: nil)
        
    }
    
    @IBAction func cancelButtonClicked(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
        
    }
    
   
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
          return 1
      }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return pickerData.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        selectectValue = pickerData[row]
        return pickerData[row]
      }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        self.selectectValue = pickerData[row]
     }
}
