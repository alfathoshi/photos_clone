//
//  LibraryView.swift
//  photos
//
//  Created by Muhammad Bintang Al-Fath on 15/04/26.
//

import SwiftUI

struct LibraryView: View {
    
    @State private var columns = [
        GridItem(.adaptive(minimum: 150), spacing: 2)
    ]
    
    var body: some View {
        NavigationStack{
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 2) {
                        ForEach(10..<21, id: \.self) { i in
                            Image("photo_\(i)")
                                .resizable()
                                .scaledToFill()
                                .id(i)
                                .clipShape(RoundedRectangle(cornerRadius: 2))
                        }
                        
                    }
                    .toolbarTitleDisplayMode(.inlineLarge)
                    .toolbar {
                        ToolbarItem(placement: .principal){
                            VStack(alignment: .leading) {
                                Text("Library")
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                Text("15 - 16 Apr 2026")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }
                            .padding(.top, 16)
                        }
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Done", systemImage: "line.3.horizontal.decrease") {
                            }
                        }
                        ToolbarSpacer(placement: .topBarTrailing)
                        ToolbarItem(placement: .topBarTrailing){
                            Text("Select")
                                .padding()
                        }
                    }
                }
                .onAppear {
                    DispatchQueue.main.async {
                        if let last = (10..<21).last {
                            proxy.scrollTo(last, anchor: .bottom)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    LibraryView()
}
