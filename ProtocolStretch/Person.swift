//
//  Person.swift
//  ProtocolStretch
//
//  Created by James Pacheco on 2/28/16.
//  Copyright © 2016 James Pacheco. All rights reserved.
//

import Foundation

class Person: Equatable {
    private let kFirstName = "firstName"
    private let kLastName = "lastName"
    private let kAge = "age"
    
    let firstName: String
    let lastName: String
    let age: Int
    var fullName: String {
        return firstName + " " + lastName
    }
    
    var dictionaryCopy: [String: AnyObject] {
        return [kFirstName: firstName, kLastName: lastName, kAge: age]
    }

    init(firstName: String, lastName: String, age: Int) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
    }
    
    init?(dictionary: [String: AnyObject]) {
        guard let firstName = dictionary[kFirstName] as? String,
            lastName = dictionary[kLastName] as? String,
            age = dictionary[kAge] as? Int else {return nil}
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
    }
    
}

func ==(lhs: Person, rhs: Person) -> Bool {
    return lhs.fullName == rhs.fullName && lhs.age == rhs.age
}