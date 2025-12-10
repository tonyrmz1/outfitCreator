//
//  ArmarioController.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 29/10/25.
//

import UIKit

class ArmarioController: UIViewController, UITableViewDelegate, UITableViewDataSource, ItemApiDelegate {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var armarioLabel: UILabel!
    
    // cell reuse id (cells that scroll out of view can be reused)
    let cellReuseIdentifier = "cell"
    
    /*let o1: OutfitItem = OutfitItem(name: "Camisa Azul", category: "top", brand: "Mango", urlImage: "https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcRU04eeEjT4Gol9-wgao9EGV94PdlM_vPtC4plPfn_EpMzJCkX3QjL6LZSlcUcGBbptAgjA11cdEbQsXFJQJosW-HuYfYcU3Ih_mcsR4sUlkq2I_Tu4sx8&usqp=CAc")
    let o2: OutfitItem = OutfitItem(name: "Pantalon", category: "bottom", brand: "Zara", urlImage: "https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcSO8APDHu2OmbF_33fWH6Dg_JyyR7boIg7S2aoiFfcpDIvYHqMPHpa7PydnAORdPut0Ij1r4wG6lnqHt9IPybZQZ0hdnesEqQ31EzeVvIt6&usqp=CAc")
    let o3: OutfitItem = OutfitItem(name: "Gorra", category: "compolement", brand: "Nike", urlImage: "https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcSL6Cg-C4GnVLUcrF2YEC6on3CoEuGVKTIpf9hRVNfUMcvOsoaleRYHND4OrmXa8KZYCYp-Y0jeuh-thtAkVDfiHZnEA2xt0qxmRYgoVWE&usqp=CAc")
    
    let completo: OutfitItem = OutfitItem(name: "Zapatillas blancas", color: "blanco", category: "bottom", brand: "Calvin Klein", urlImage: "https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcS3f5L9Ye-cqb5gevtP7AirKve5DQlJ9oxq3L7sBL4ouUe0jx5sfNTxWKeWEfQyaXjr7lUXow1M10VfZiYvbedYNvvcUt-IsdxwCTR9wlF2&usqp=CAc", tag: "yeah")*/
    
    var items = [OutfitItemModel]()
    var itemApiManager = ItemApiManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        itemApiManager.delegate = self
        itemApiManager.fetchItems()
        self.tableView.separatorStyle = .none
        
        /*items.append(o1)
        items.append(o2)
        items.append(o3)
        items.append(completo)*/
        
        
        
        // Register the table view cell class and its reuse id
        self.tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseIdentifier)
        
        // (optional) include this line if you want to remove the extra empty cell divider lines
        // self.tableView.tableFooterView = UIView()
        
    
        self.tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        // This view controller itself will provide the delegate methods and row data for the table view.
        tableView.delegate = self
        tableView.dataSource = self

    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print(items.count)
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = Bundle(for: CardTableViewCell.self).loadNibNamed("CardTableViewCell", owner: self)?.first as! CardTableViewCell
        cell.brandLabel.text = items[indexPath.row].brand?.description
        cell.nameLabel.text = items[indexPath.row].name.description
        
        if let url = URL(string: items[indexPath.row].urlImage!){
            getData(from: url) { data, response, error in
                guard let data = data, error == nil else { return }
                // always update the UI from the main thread
                DispatchQueue.main.async() { [weak self] in
                    cell.ImageItem.image = UIImage(data: data)
                }
            }
        }
        
        return cell
        
    }
    
    // method to run when table view cell is tapped
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("You tapped cell number \(indexPath.row).")
    }
    
    
    func getData(from url: URL, completion: @escaping (Data?, URLResponse?, Error?) -> ()) {
        URLSession.shared.dataTask(with: url, completionHandler: completion).resume()
    }
    
    func didUpdateItems(itemApiManager: ItemApiManager, items: [OutfitItemModel]){
        print(items)
        DispatchQueue.main.async {
            self.items = items
            self.tableView.reloadData()
        }
        
    }
   
}
