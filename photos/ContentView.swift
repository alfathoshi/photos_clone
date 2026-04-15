//
//  ContentView.swift
//  photos
//
//  Created by Muhammad Bintang Al-Fath on 15/04/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var searchText = ""
    
    var body: some View {
        TabView{
            Tab("Library", systemImage: "photo.on.rectangle"){
                LibraryView()
            }
            Tab("Collections", systemImage: "square.stack.fill"){
                LibraryView()
            }
            Tab(role: .search){
              
            }
            
        }
        .contentMargins(.bottom, 12)
        .contentMargins(.top, 24)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
