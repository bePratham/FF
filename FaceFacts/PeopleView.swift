//
//  PeopleView.swift
//  FaceFacts
//
//  Created by Pratham Singh on 20/08/25.
//

import Foundation
import SwiftUI
import SwiftData

struct PeopleView:View {
    @Environment(\.modelContext) var modelContext
    @Query var people: [Person]
    
    var body: some View {
        List{
            ForEach(people){
                person in
                NavigationLink(value: person){
                    Text(person.name)
                }
            }.onDelete(perform: deletePeople)
        }
    }
    init(searchString: String = ""){
        _people = Query(filter: #Predicate{
            person in
            if searchString.isEmpty{
                true
            } else{
            person.name
            .localizedStandardContains(searchString)
        }})
    }
    func deletePeople(at offsets: IndexSet){
        for offset in offsets{
            let person = people[offset]
            modelContext.delete(person)
        }
    }
}
