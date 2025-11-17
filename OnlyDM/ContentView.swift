//
//  ContentView.swift
//  OnlyDM
//
//  Created by Antoine on 15/11/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://www.instagram.com/direct/inbox/")!)
    }
}

#Preview {
    ContentView()
}
