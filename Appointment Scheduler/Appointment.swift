//
//  Appointment.swift
//  Appointment Scheduler
//
//  Created by Augustine Salas(UST,IN) on 21/03/26.
//

import Foundation
import SwiftData

@Model
class Appointment {
    
    var title: String
    var appointmentDate: Date
    var isAttended: Bool
    
    
    init(title: String, currDate: Date, attended: Bool = false) {
        self.title = title
        self.appointmentDate = currDate
        self.isAttended = attended
    }
    
}

