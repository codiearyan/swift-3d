//import SwiftUI
//import SceneKit
//import UIKit
//
//// MARK: - Data Model
//struct PrizeItem: Identifiable {
//	let id = UUID()
//	let text: String
//	let color: UIColor
//}
//
//// MARK: - Main View
//struct PrizeWheelView: View {
//	@State private var scene: SCNScene? = nil
//	@State private var wheelContainerNode: SCNNode? = nil
//	@State private var isSpinning: Bool = false
//	@State private var winMessage: String = "Tap Spin!"
//	
//	// 16 Items
//	let items: [PrizeItem] = (0..<16).map { i in
//		let isWin = i % 2 == 0
//		return PrizeItem(
//			text: isWin ? "$100" : "LOSE",
//			color: isWin ? .systemYellow : .systemRed
//		)
//	}
//	
//	var body: some View {
//		ZStack {
//			Color(red: 0.1, green: 0.1, blue: 0.1).ignoresSafeArea()
//			
//			VStack(spacing: 0) {
//				ZStack {
//					if let scene = scene {
//						SceneViewContainer(scene: scene)
//							.frame(height: 300)
//					} else {
//						Text("Loading Wheel-only.scn ...")
//							.foregroundColor(.white)
//					}
//					
//					
//					VStack {
//						Image(systemName: "arrowtriangle.down.fill")
//							.resizable()
//							.frame(width: 50, height: 50)
//							.foregroundColor(.red)
//							.shadow(radius: 4)
//							.offset(y: 40)
//						Spacer()
//					}
//					.frame(height: 500)
//				}
//				
//				VStack(spacing: 20) {
//					Text(winMessage)
//						.font(.title)
//						.bold()
//						.foregroundColor(.white)
//						.padding()
//						.background(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.3), lineWidth: 1))
//					
//					Button(action: spinWheel) {
//						Text(isSpinning ? "SPINNING..." : "SPIN NOW")
//							.font(.title3)
//							.bold()
//							.foregroundColor(.black)
//							.frame(maxWidth: .infinity)
//							.padding()
//							.background(isSpinning ? Color.gray : Color.yellow)
//							.cornerRadius(15)
//					}
//					.disabled(isSpinning)
//				}
//				.padding()
//			}
//		}
//		.onAppear {
//			setupScene()
//		}
//	}
//	
//	// MARK: - Scene Setup
//	func setupScene() {
//		guard let loadedScene = SCNScene(named: "Wheel-only.scn") else {
//			print("ERROR: Wheel-only.scn not found.")
//			return
//		}
//		
//		let root = loadedScene.rootNode
//		
//		
//		let container = SCNNode()
//		container.name = "WheelContainer"
//		root.addChildNode(container)
//		
//		
//		var sliceNodes: [SCNNode] = []
//		root.enumerateChildNodes { (node, stop) in
//			if let name = node.name, name.contains("Circle") {
//				if node.childNodes.count > 0 {
//					sliceNodes.append(node)
//				}
//			}
//		}
//		
//		print("Found \(sliceNodes.count) slice nodes.")
//		
//		for node in sliceNodes {
//			let transform = node.convertTransform(SCNMatrix4Identity, to: container)
//			node.transform = transform
//			node.removeFromParentNode()
//			container.addChildNode(node)
//		}
//		
//		
//		let (minVec, maxVec) = container.boundingBox
//	
//		let centerX = (minVec.x + maxVec.x) / 2
//		let centerY = (minVec.y + maxVec.y) / 2
//		let centerZ = (minVec.z + maxVec.z) / 2
//		
//		// Set the pivot to that center point.
//		container.pivot = SCNMatrix4MakeTranslation(centerX, centerY, centerZ)
//		
//		container.scale = SCNVector3(40, 40, 40)
//		container.eulerAngles.x = 0
//		
//		
//		container.position.y = 0
//		
//		let cameraNode = SCNNode()
//		cameraNode.camera = SCNCamera()
//		cameraNode.position = SCNVector3(0, 0, 60)
//		root.addChildNode(cameraNode)
//		
//		self.wheelContainerNode = container
//		self.scene = loadedScene
//	}
//	
//	// Animation
//	func spinWheel() {
//		guard let wheel = wheelContainerNode, !isSpinning else { return }
//		
//		isSpinning = true
//		winMessage = "Spinning..."
//		
//		let winningIndex = Int.random(in: 0..<items.count)
//		let degreesPerSlice = 360.0 / Double(items.count)
//		
//		let fullRotations = 360.0 * 5.0
//		let targetAngle = Double(winningIndex) * degreesPerSlice
//		let totalRotation = fullRotations + targetAngle
//		
//		let spinAction = SCNAction.rotateBy(
//			x: 0,
//			y: 0,
//			z: CGFloat(totalRotation * (.pi / 180.0)),
//			duration: 3.0
//		)
//		spinAction.timingMode = .easeOut
//		
//		wheel.runAction(spinAction) {
//			DispatchQueue.main.async {
//				self.isSpinning = false
//				self.winMessage = "Result: \(self.items[winningIndex].text)"
//			}
//		}
//	}
//}
//
//struct SceneViewContainer: UIViewRepresentable {
//	let scene: SCNScene
//	
//	func makeUIView(context: Context) -> SCNView {
//		let view = SCNView()
//		view.scene = scene
//		view.backgroundColor = .clear
//		view.allowsCameraControl = true
//		view.autoenablesDefaultLighting = true
//		return view
//	}
//	
//	func updateUIView(_ uiView: SCNView, context: Context) {}
//}
