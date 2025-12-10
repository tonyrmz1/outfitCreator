//
//  ArmarioController.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 29/10/25.
//

import UIKit

class AddController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource{
    
    
    @IBOutlet weak var nameText: UITextField!
    @IBOutlet weak var tagText: UITextField!
    @IBOutlet weak var urlImageText: UITextField!
    @IBOutlet weak var brandText: UITextField!
    @IBOutlet weak var categoryText: UITextField!
    @IBOutlet weak var colorPickerView: UIPickerView!
    
    var newItem: OutfitItemModel?
    var selectedColor: String?
    var colours: [String] = [String]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.colorPickerView.delegate = self
        self.colorPickerView.dataSource = self
        
        //colours = [myView, myView, myView];
        colours = ["redC", "blueC", "greenC","yellowC","orangeC","greyC","blackC","whiteC"]
        self.colorPickerView.selectRow(4, inComponent: 0, animated: true)
        
        

    }
    
    // Number of columns of data
    func numberOfComponents(in pickerView: UIPickerView) -> Int{
        return 1;
    }
    
    // The number of rows of data
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return colours.count
    }
    
    // The data to return fopr the row and component (column) that's being passed in
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return colours[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        var customView: UIView!

        // Reuse the view if possible, otherwise create a new one
        if let view = view {
            customView = view
        } else {
            customView = UIView()
        }

        // Customize your view
        customView.backgroundColor = UIColor (named: colours[row])
        
        // Ensure the view is sized correctly
        customView.sizeToFit()


        return customView
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        // Handle the selection, e.g., update a label elsewhere in your UI
        print("Selected item: \(colours[row])")
        selectedColor = colours[row]

        // To update the visual appearance of the newly and previously selected rows:
        pickerView.reloadComponent(component)
    }
    
    @IBAction func addClothes(_ sender: Any) {
        
        newItem = OutfitItemModel(name: nameText.description, color: selectedColor!.description, category: categoryText.description, brand: brandText.description, urlImage: urlImageText.description, tag: tagText.description)
        print("New clothes added")
        printContent(newItem!)
    }
}
