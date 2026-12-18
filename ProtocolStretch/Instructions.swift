//
//  Instructions.swift
//  ProtocolStretch
//
//  Created by James Pacheco on 2/28/16.
//  Copyright © 2016 James Pacheco. All rights reserved.
//

/*
In the project provided, the Person object is set up to use NSUserDefaults as persistence since it has a var dictionaryCopy and a failable initializer that will turn a dictionary into a Person. Let's use this to learn a bit about protocols and protocol extensions.
 
Create a protocol called PersistentType that will require the dictionaryCopy variable and failable initializer that are already there, a variable of type String called saveKey, which will be the key under which Person objects are saved, and a function called save.
 
Make your Person object conform to the PersistentType in the class signature. The compiler should throw an error saying that you don't conform to PersistentType since you haven't yet added saveKey or func save. Go ahead and add saveKey, but hold off on save().
 
Create an extension PersistentType and put your method signature for func save(). Notice that if everything else is implemented, your compiler error saying you don't conform to PersistentType goes away. Now implement your save function to pull an array of dictionaries representing Person objects from NSUserDefaults, add this person's dictionaryCopy to the array, and re-save to the same spot in NSUserDefaults.
 
 Turn to your PersonController and create a func saveToPersistentStorage() and func loadFromPersistentStorage(). Your loadFromPersistentStorage will look just like what you remember from the NSUserDefaults lesson. Your saveToPersistentStorage function should remove what is in NSUserDefaults and then loop through your people array, calling the save function on each person. Call these two where it makes sense and check to see that your project persists data.

Black Diamond:
Create another class called Family that has parents and kids and conforms to the PersistentType protocol. Change the tableView so that it shows a list of families, and when you tap on a cell it takes you to a list of the people inside the family. This will require you to create a FamilyController that looks similar to the PersonController.

*/