//
//  ContentView.swift
//  test-app
//
//  Created by Aryan Bhati on 18/11/25.
//

import SwiftUI
//import RealityKit

//struct RealityComponent: View {
//	var body: some View {
//		VStack {
//			
//			
//			RealityView { content in
//				content.camera = .virtual
//				if let airplane = try? await ModelEntity(named: "star") {
//					content.add(airplane)
//				}
//			}
//		}
//	}
//}

struct ContentView: View {
    var body: some View {
        VStack {
		HomeView()
//		PrizeWheelView()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
