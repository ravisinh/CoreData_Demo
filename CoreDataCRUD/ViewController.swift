//
//  ViewController.swift
//  CoreDataCRUD
//
// Created by Ravi on 12/4/24.
//

import UIKit
import CoreData

class ViewController: UIViewController {

    //As we know that container is set up in the AppDelegates so we need to refer that container.
    var appDelegate = UIApplication.shared.delegate as? AppDelegate
    
    //We need to create a context from this container
    var managedContext = NSManagedObjectContext()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        managedContext = (appDelegate?.persistentContainer.viewContext)!
        managedContext.undoManager = UndoManager()
        
    }
    
    @IBAction func createData(_ sender: Any) {
        createData()
    }
    
    @IBAction func retrieveData(_ sender: Any) {
        retrieveData()
    }
    
    @IBAction func updateData(_ sender: Any) {
        
        updateData()
    }
    
    @IBAction func deleteData(_ sender: Any) {
        
        deleteData()
    }
    
    
    @IBAction func undoTapped(_ sender: UIButton) {
        if managedContext.undoManager?.canUndo == true {
            managedContext.undoManager?.undo()
        }
    }
    
    @IBAction func redoTapped(_ sender: UIButton) {
        if managedContext.undoManager?.canRedo == true {
            managedContext.undoManager?.redo()
        }
    }
    
    
    func createData(){
        
        //As we know that container is set up in the AppDelegates so we need to refer that container.
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        
        //We need to create a context from this container
        let managedContext = appDelegate.persistentContainer.viewContext
        
        //Now let’s create an entity and new user records.
        let userEntity = NSEntityDescription.entity(forEntityName: "User", in: managedContext)!
        
        //final, we need to add some data to our newly created record for each keys using
        //here adding 5 data with loop
        
        for i in 1...5 {
            
            let user = NSManagedObject(entity: userEntity, insertInto: managedContext)
            user.setValue("Ravi\(i)", forKeyPath: "username")
            user.setValue("Ravi\(i)@test.com", forKey: "email")
            user.setValue("Ravi\(i)", forKey: "password")
        }

        //Now we have set all the values. The next step is to save them inside the Core Data
        
        do {
            try managedContext.save()
           
        } catch let error as NSError {
            print("Could not save. \(error), \(error.userInfo)")
        }
    }
    
    
    
    
    
    func retrieveData() {
        
        //As we know that container is set up in the AppDelegates so we need to refer that container.
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        
        //We need to create a context from this container
        let managedContext = appDelegate.persistentContainer.viewContext
        
        //Prepare the request of type NSFetchRequest  for the entity
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "User")
        
//        fetchRequest.fetchLimit = 1
//        fetchRequest.predicate = NSPredicate(format: "username = %@", "Ankur")
//        fetchRequest.sortDescriptors = [NSSortDescriptor.init(key: "email", ascending: false)]
//
        do {
            let result = try managedContext.fetch(fetchRequest)
            for data in result as! [NSManagedObject] {
                print(data.value(forKey: "username") as! String)
            }
            
        } catch {
            
            print("Failed")
        }
    }
    
    func updateData(){
    
        //As we know that container is set up in the AppDelegates so we need to refer that container.
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        
        //We need to create a context from this container
        let managedContext = appDelegate.persistentContainer.viewContext
        
        let fetchRequest:NSFetchRequest<NSFetchRequestResult> = NSFetchRequest.init(entityName: "User")
        fetchRequest.predicate = NSPredicate(format: "username = %@", "Ravi1")
        do
        {
            let test = try managedContext.fetch(fetchRequest)
   
                let objectUpdate = test[0] as! NSManagedObject
                objectUpdate.setValue("Ravi", forKey: "username")
                objectUpdate.setValue("ravi@gmail.com", forKey: "email")
                objectUpdate.setValue("password", forKey: "password")
                do{
                    try managedContext.save()
                }
                catch
                {
                    print(error)
                }
            }
        catch
        {
            print(error)
        }
   
    }
    
     func deleteData(){
        
        //As we know that container is set up in the AppDelegates so we need to refer that container.
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        
        //We need to create a context from this container
        let managedContext = appDelegate.persistentContainer.viewContext
        
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "User")
        fetchRequest.predicate = NSPredicate(format: "username = %@", "Ravi3")
       
        do
        {
            let test = try managedContext.fetch(fetchRequest)
            
            let objectToDelete = test[0] as! NSManagedObject
            managedContext.delete(objectToDelete)
            
            do{
                try managedContext.save()
            }
            catch
            {
                print(error)
            }
            
        }
        catch
        {
            print(error)
        }
    }
    

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}

