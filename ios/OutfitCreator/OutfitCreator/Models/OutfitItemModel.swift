//
//  Item.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 4/11/25.
//

import Foundation

class OutfitItemModel: Decodable {
    var id: Int?
    var name: String
    var color: String
    var category: String
    var brand: String?
    var urlImage: String?
    var tag: String?
    
    init(){
        self.name = ""
        self.color = ""
        self.category = ""
        self.brand = ""
        self.urlImage = ""
        self.tag = ""
    }
    
    init(name: String, color: String, category: String, brand: String, urlImage: String, tag: String) {
        self.name = name
        self.color = color
        self.category = category
        self.brand = brand
        self.urlImage = urlImage
        self.tag = tag
    }
    
    init(name: String, category: String, brand: String, urlImage: String) {
        self.name = name
        self.color = "Blanco"
        self.category = category
        self.brand = brand
        self.urlImage = urlImage
        self.tag = "#polo #nike"
    }
    
    static let example = OutfitItemModel(name: "Polo", color: "Blanco", category: "Top", brand: "Nike", urlImage: "https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.nike.com%2Fes%2Fp%2Fwomens-polo-shirts%2F%3Fcid%3D10101&psig=AEnI_mX_v7777777777777777777777777&ust=1608439777777777", tag: "#polo #nike")
}
