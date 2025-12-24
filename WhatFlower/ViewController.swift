//
//  ViewController.swift
//  WhatFlower
//
//  Created by Cengiz Ekmekçi on 23.12.2025.
//

import UIKit
import CoreML
import Vision
import Alamofire
import SwiftyJSON
import SDWebImage
class ViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    
    
    @IBOutlet weak var flowerImageView: UIImageView!
    let imagePicker = UIImagePickerController()
    
    @IBOutlet weak var flowerDescription: UITextView!
    let wikipediaURl = "https://en.wikipedia.org/w/api.php"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        imagePicker.sourceType = .camera
        
        flowerDescription.isEditable = false
        flowerDescription.isHidden = true
        
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let userFlowerImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            flowerImageView.image = userFlowerImage
            guard let ciImage = CIImage(image: userFlowerImage) else {
                fatalError( "Couldn't convert UIImage to CIImage")
            }
            detect(image: ciImage)
        }
        imagePicker.dismiss(animated: true, completion: nil)
        
    }
    // Classification on Flowers
    func detect(image: CIImage){
        guard let model = try? VNCoreMLModel(for: FlowerClassifier().model) else {
            fatalError("Couldn't load model")
        }
        let request = VNCoreMLRequest(model: model) { request, error in
            guard let results = request.results?.first as? VNClassificationObservation else {
                fatalError("Model Failed.")
            }
            self.navigationItem.title = results.identifier.capitalized
            self.requestInfo(flowerName: results.identifier)
        }
        let handler = VNImageRequestHandler(ciImage: image)
        do{
            try handler.perform([request])
        }catch {
            print(error)
        }
    }
    
    func requestInfo(flowerName: String){
        let parameters : [String:String] = [
          "format" : "json",
          "action" : "query",
          "prop" : "extracts|pageimages",
          "exintro" : "",
          "explaintext" : "",
          "titles" : flowerName,
          "indexpageids" : "",
          "redirects" : "1",
          "pithumbsize" : "500"
          ]
        
        
        AF.request(wikipediaURl, method: .get, parameters: parameters).responseJSON { (response) in
            switch response.result {
            case .success(let value):
                let json = JSON(value)
                let pageID = json["query"]["pageids"][0].stringValue
                let extract = json["query"]["pages"][pageID]["extract"].stringValue
                let flowerImageUrl = json["query"]["pages"][pageID]["thumbnail"]["source"].stringValue
                
                print("Got info from Wikipedia!")
                print(response)
                
                DispatchQueue.main.async {
                    self.flowerDescription.isHidden = false
                    self.flowerDescription.text = extract
                    
                }
                self.flowerImageView.sd_setImage(with: URL(string: flowerImageUrl))
            case .failure(let error):
                print(error)
            }
        }
    }
    
    

    @IBAction func cameraTapped(_ sender: UIBarButtonItem) {
        present(imagePicker, animated: true, completion: nil)
    }
    
}

