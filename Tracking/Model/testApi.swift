//
//  testApi.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 23/02/2022.
//

import Foundation
import UIKit
import Alamofire


class TesTAPI : NSObject {
    
    class func TeST( view: UIView ,completion: @escaping (_ error: Error?, _ success: Bool,TestModel?)->()){
        let url = "https://www.utrackingme.com/ims/api/gps/getlastpopupinfo/18682"
        
        print("TesTurrl \(url)")
        
        Alamofire.request(url, method: .get, encoding: URLEncoding.default, headers: nil)
            .validate(statusCode: 200..<800)
            .responseJSON { response in
                
                switch response.result
                {
                case .failure(let error):
                    completion(error, false, nil)
                    print(error)
                case .success( _):
                  //  print("TEst list \(String(describing: response.result.value))")
                    if let list = Parsing.parseTest(jsonData: response) {
                        print("Places \(list)")
                        completion(nil, true, list)
                    }else{
                        print("Faled")
                        completion(nil, false, nil)
                    }
             
                }
              }
           }

}

