//
//  ArmarioController.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 29/10/25.
//

import UIKit

class OutfitsController: UIViewController {
    
    
    @IBOutlet weak var generateOutfitButton: UIButton!
    @IBOutlet weak var armarioLabel: UILabel!
    
    let outfitApiManager = OutfitApiManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func generateOutfit(_ sender: Any) {
        print("Generar prenda")
        //crear de forma aleatorio un outfit cogiendo un top, un bottom, un calzado y uno o dos acessorios si hay disponibles
    }
}
