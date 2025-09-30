//
//  TrackListViewController.swift
//  Lesson 2 - TableView
//
//  Created by Феликс on 30.09.2025.
//

import UIKit

class TrackListViewController: UITableViewController {
    
    var artists = Artist.getArtists()
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        artists.count
    }
 
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SingerCell", for: indexPath)
        let artist = artists[indexPath.row]
        
        let artistNameLabel = cell.viewWithTag(1001) as! UILabel
        artistNameLabel.text = artist.name
        
        let albumLabel = cell.viewWithTag(1002) as! UILabel
        albumLabel.text = artist.album
        
        let albumImage = cell.viewWithTag(1000) as! UIImageView
        albumImage.image = UIImage(named: artist.picture)
        

        return cell
    }
    
    // этот код закомментировать ---------------------------->
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "AlbumInformationViewController") as! AlbumInformationViewController
        
        vc.artist = artists[indexPath.row]
        
        navigationController?.show(vc, sender: self)
    }
    //--------------------------------------------<


    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        95
    }

    // этот код раззкомментировать ---------------------------->
//    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
//        if let indexPath = tableView.indexPathForSelectedRow {
//            let detailsVC = segue.destination as? AlbumInformationViewController
//            detailsVC?.artist = artists[indexPath.row]
//        }
//    }
}
    //-----------------------------------------------------------<
