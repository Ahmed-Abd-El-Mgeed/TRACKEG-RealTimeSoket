//
//  Parsing.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 23/02/2022.
//


import UIKit
import Alamofire

public class Parsing {

    //Parse TesTData
    static func parseTest(jsonData: DataResponse<Any>?) -> TestModel? {
        
        var user: TestModel?
        do{
            user = try JSONDecoder().decode(TestModel.self, from: (jsonData?.data!)!)
            
        }catch {
            print("Error: \(error)")
        }
        return user!
    }
}
