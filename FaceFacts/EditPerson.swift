//
//  EditPerson.swift
//  FaceFacts
//
//  Created by Pratham Singh on 19/08/25.
//

import Foundation
import SwiftUI

struct EditPersonView: View {
    @Bindable var person: Person
    
    var body: some View{
        Text("Hello, jiii")
        Form{
            Section{
                TextField("Name", text: $person.name)
                    .textContentType(.name)
                
                TextField("EMail address", text: $person.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }
            Section("Notes"){
                TextField("Details about this person", text:
                            $person.details, axis: .vertical)
            }
        }
        .navigationTitle("Edit Person")
        .navigationBarTitleDisplayMode(.inline)
    }
}
