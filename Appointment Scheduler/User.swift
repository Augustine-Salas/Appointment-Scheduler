//
//  User.swift
//  Appointment Scheduler
//
//  Created by Augustine Salas(UST,IN) on 28/03/26.
//

import SwiftData

@Model
class User {
    var username: String
    var password: String
    
    init(username: String, password: String) {
        self.username = username
        self.password = password
    }
}
