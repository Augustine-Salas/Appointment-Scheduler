//
//  ContentView.swift
//  Appointment Scheduler
//
//  Created by Augustine Salas(UST,IN) on 21/03/26.
//

import SwiftUI
import SwiftData

struct AppointmentSchedulerView: View {

    @FocusState private var isTextFieldFocused: Bool
    
    @State private var appointmentTitle: String = ""
    @State private var selectDate: Date = Date()
    
    @Query(sort: \Appointment.appointmentDate) private var appointmentList: [Appointment]
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        VStack {
            Text("Appointment Scheduler")
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            TextField("Title", text: $appointmentTitle)
                .focused($isTextFieldFocused)
                .border(Color(.blue), width: isTextFieldFocused ? 2 : 1)
            DatePicker("Appointment Date:", selection: $selectDate, in: Date()...)
            Button("Add Appointment"){
                isTextFieldFocused = false
                addAppointment()
            }
            .buttonStyle(.borderedProminent)
            .disabled(appointmentTitle.isEmpty)
            
            List{
                ForEach(appointmentList){ appointment in
                    HStack{
                        VStack(alignment: .leading){
                            Text(appointment.title)
                                
                            Text(appointment.appointmentDate.formatted(date: .abbreviated, time: .shortened))
                        }
                        .strikethrough(appointment.isAttended)
                        .onTapGesture {
                            toggleAttendance(appointment)
                        }
                        Spacer()
                        Image(systemName: appointment.isAttended ? "checkmark.circle" : "clock")
                    }
                }
                .onDelete(perform: deleteAppointment)
            }
        }
        .padding()
    }
    
    func addAppointment() {
        let newAppointment = Appointment(title: appointmentTitle, currDate: selectDate)
        modelContext.insert(newAppointment)
        appointmentTitle = ""
        selectDate = Date()
    }
    
    func toggleAttendance(_ appointment: Appointment) {
        appointment.isAttended.toggle()
    }
    
    func deleteAppointment(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(appointmentList[index])
        }
    }
}

#Preview {
    AppointmentSchedulerView()
        .modelContainer(for: Appointment.self, inMemory: true)
}
