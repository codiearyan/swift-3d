//
//  HomeView.swift
//  test-app
//
//  Created by Aryan Bhati on 18/11/25.
//

import SwiftUI
import SceneKit

struct CustomSceneView: UIViewRepresentable {
	@Binding var scene: SCNScene?
	
	func makeUIView(context: Context) -> UIView {
		let view = SCNView()
//		let material = SCNMaterial()
//		material.diffuse.contents = UIImage(named: "txt")
		view.allowsCameraControl = true
		view.autoenablesDefaultLighting = true
		view.antialiasingMode = .multisampling2X
		view.scene = scene
		view.backgroundColor = .clear
		return view
	}
	
	func updateUIView(_ uiView: UIViewType, context: Context) {}
}

struct HomeView: View {
	// Note: Change this file to test new ones
	@State var scene: SCNScene? = SCNScene(named: "Wheel-only.scn")
	@State var isVerticalLook: Bool = true
	@State var selectedAnimation: String? = nil
	@GestureState var offset: CGFloat = 0
	
	var body: some View {
		VStack(spacing: 0) {
	
			CustomSceneView(scene: $scene)
				.frame(maxHeight: .infinity)
			
			VStack(spacing: 20) {
				CustomSeeker()
				
			
//				HStack(spacing: 15) {
//					Text("Rotate:")
//						.foregroundStyle(.white)
//						.fontWeight(.medium)
//					
//					Button {
//						withAnimation(.easeInOut) {
//							isVerticalLook = true
//						}
//					} label: {
//						Text("Vertical")
//							.fontWeight(.semibold)
//							.foregroundStyle(isVerticalLook ? .black : .white)
//							.padding(.vertical, 8)
//							.padding(.horizontal, 16)
//							.background {
//								RoundedRectangle(cornerRadius: 8)
//									.fill(isVerticalLook ? .white : .white.opacity(0.2))
//							}
//					}
//					
//					Button {
//						withAnimation(.easeInOut) {
//							isVerticalLook = false
//						}
//					} label: {
//						Text("Horizontal")
//							.fontWeight(.semibold)
//							.foregroundStyle(!isVerticalLook ? .black : .white)
//							.padding(.vertical, 8)
//							.padding(.horizontal, 16)
//							.background {
//								RoundedRectangle(cornerRadius: 8)
//									.fill(!isVerticalLook ? .white : .white.opacity(0.2))
//							}
//					}
//				}
				
			
//				AnimationButtonsView()
			}
			.padding()
		}
		.background(Color.black)
		.ignoresSafeArea()
	}
	

	@ViewBuilder
	func CustomSeeker() -> some View {
		GeometryReader { _ in
			Rectangle()
				.trim(from: 0, to: 0.474)
				.stroke(.linearGradient(colors: [
					.clear,
					.clear,
					.white.opacity(0.2),
					.white.opacity(0.6),
					.white,
					.white.opacity(0.6),
					.white.opacity(0.2),
					.clear,
					.clear
				], startPoint: .leading, endPoint: .trailing), style: .init(lineWidth: 2, lineCap: .round, lineJoin: .round, miterLimit: 1, dash: [3], dashPhase: 1))
				.offset(x: offset)
				.overlay {
					HStack(spacing: 3) {
						Image(systemName: "arrowtriangle.left.fill")
							.font(.caption)
						Image(systemName: "arrowtriangle.right.fill")
							.font(.caption)
					}
					.padding(.vertical, 10)
					.padding(.horizontal, 7)
					.background {
						RoundedRectangle(cornerRadius: 10, style: .continuous)
							.fill(.white)
					}
					.offset(y: -10)
					.offset(x: offset)
					.gesture(
						DragGesture()
							.updating($offset, body: { value, out, _ in
								out = value.location.x - 20
							})
					)
				}
		}
		.onChange(of: offset, { _, _ in
			rotateModel(animate: offset == .zero)
		})
		.frame(height: 20)
		.animation(.easeInOut(duration: 0.4), value: offset == .zero)
	}
	

	@ViewBuilder
	func AnimationButtonsView() -> some View {
		VStack(alignment: .leading, spacing: 12) {
			Text("Animations")
				.font(.title2)
				.fontWeight(.bold)
				.foregroundStyle(.white)
			
			
			let animations = getAvailableAnimations()
			
			if animations.isEmpty {
				Text("No animations found")
					.foregroundStyle(.gray)
					.padding()
			} else {
				ScrollView(.horizontal, showsIndicators: false) {
					HStack(spacing: 12) {
						ForEach(animations, id: \.self) { animationKey in
							Button {
								playAnimation(named: animationKey)
							} label: {
								Text(animationKey)
									.fontWeight(.semibold)
									.foregroundStyle(selectedAnimation == animationKey ? .black : .white)
									.padding(.vertical, 12)
									.padding(.horizontal, 20)
									.background {
										RoundedRectangle(cornerRadius: 10)
											.fill(selectedAnimation == animationKey ? .white : .white.opacity(0.2))
									}
							}
						}
					}
				}
			}
		}
	}
	

	func getAvailableAnimations() -> [String] {
		guard let scene = scene else { return [] }
		
		var animationKeys: Set<String> = []
		

		scene.rootNode.enumerateChildNodes { node, _ in
			node.animationKeys.forEach { key in
				animationKeys.insert(key)
			}
		}
		
		return Array(animationKeys).sorted()
	}
	

	func playAnimation(named key: String) {
		guard let scene = scene else { return }
		
		selectedAnimation = key
		
		// Stop all current animations first
		scene.rootNode.enumerateChildNodes { node, _ in
			node.removeAllAnimations()
		}
		
		// Try multiple methods to play the animation
		var animationPlayed = false
		
		// Method 1: Try animation player
		scene.rootNode.enumerateChildNodes { node, _ in
			if let player = node.animationPlayer(forKey: key) {
				player.stop()
				player.play()
				animationPlayed = true
			}
		}
		
	
		print("Animation '\(key)' played: \(animationPlayed)")
	}
	
	// MARK: - Model Rotation
	func rotateModel(animate: Bool = false) {
		let newAngle = Float((offset) * .pi / 180)
		
		if animate {
			SCNTransaction.begin()
			SCNTransaction.animationDuration = 0.4
		}
		
		if isVerticalLook {
			scene?.rootNode.eulerAngles.y = newAngle
		} else {
			scene?.rootNode.eulerAngles.x = newAngle
		}
		
		if animate {
			SCNTransaction.commit()
		}
	}
}
