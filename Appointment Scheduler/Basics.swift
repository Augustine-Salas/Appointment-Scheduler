//
//  Basics.swift
//  Appointment Scheduler
//
//  Created by Augustine Salas(UST,IN) on 21/03/26.
//

import Playgrounds
import Foundation

#Playground {
    
    let date = Date()
    print(date)
    
    let formatter = DateFormatter()
    formatter.dateFormat = "MMM dd, hh:mm a"
    
    let currDate = formatter.string(from: date)
    print(currDate)
}
