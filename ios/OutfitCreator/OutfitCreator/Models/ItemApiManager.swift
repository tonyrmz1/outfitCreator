//
//  OutfitApiManager.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 10/12/25.
//

import Foundation

protocol ItemApiDelegate{
    func didUpdateItems(itemApiManager: ItemApiManager, items: [OutfitItemModel])
    
}

struct ItemApiManager {
    let ItemApiUrl: String = "http://localhost:8080/api/item"
    var delegate: ItemApiDelegate?
    
    func fetchItem(id: Int){
        let urlString = "\(ItemApiUrl)/\(id)"
        performRequest(urlString: urlString)
    }
    
    func fetchItems(){
        let urlString = "\(ItemApiUrl)/all"
        performRequest(urlString: urlString)
    }
    
    func performRequest(urlString: String){
        //1. Create URL
        if let url = URL(string: urlString){
            //2. Create a URLSession
            let session = URLSession(configuration: .default)
            //3. Give the session a task
            let task = session.dataTask(with: url, completionHandler: handleResponse(data:urlResponse:error:))
            //4. Start the task
            task.resume()
        }
    }
    
    func handleResponse(data: Data?, urlResponse: URLResponse?, error: Error?){
        if error != nil{
            print(error!)
        }
        
        if let safeData = data{
            do{
                let jsonDecoder = JSONDecoder()
                let itemData = try jsonDecoder.decode([OutfitItemModel].self, from: safeData)
                self.delegate?.didUpdateItems(itemApiManager: self, items: itemData)
            }catch{
                print(error)
            }
        }
    }
}
