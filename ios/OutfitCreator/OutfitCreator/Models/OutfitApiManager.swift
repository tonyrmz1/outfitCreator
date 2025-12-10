//
//  OutfitApiManager.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 10/12/25.
//

import Foundation

struct OutfitApiManager {
    let OutfitApiUrl: String = "http://localhost:8080/api/outfit"
    
    func fetchOutfit(id: Int){
        let urlString = "\(OutfitApiUrl)/\(id)"
        performRequest(urlString: urlString)
    }
    
    func fetchOutfits(){
        let urlString = "\(OutfitApiUrl)/all"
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
        
    }
}
