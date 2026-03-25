//
//  Appointment_SchedulerApp.swift
//  Appointment Scheduler
//
//  Created by Augustine Salas(UST,IN) on 21/03/26.
//

import SwiftUI
import SwiftData
@main
struct Appointment_SchedulerApp: App {
    var body: some Scene {
        WindowGroup {
            AppointmentSchedulerView()
        }
        .modelContainer(for: Appointment.self)
    }
}
