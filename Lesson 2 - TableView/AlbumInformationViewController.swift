//
//  AlbumInformationViewController.swift
//  Lesson 2 - TableView
//
//  Created by Феликс on 30.09.2025.
//

import UIKit

class AlbumInformationViewController: UIViewController {

    @IBOutlet weak var albumImage: UIImageView!
    @IBOutlet weak var AlbumNameLabel: UILabel!
    
    var artist: Artist!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = artist.name
        AlbumNameLabel.text = artist.album
        albumImage.image = UIImage(named: artist.picture)
    }
    
}
