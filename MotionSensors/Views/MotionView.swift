//
//  MotionView.swift
//  MotionSensors
//
//  Created by jeffrey lullen on 5/14/26.
//

import SwiftUI


struct MotionView: View {
    
    @StateObject var viewModel:MotionVM = MotionVM()
    
    var body: some View {
        VStack(spacing:12){
            Text("The Motion Lab").font(.title).bold()
            HStack(spacing:20){
                Button("Start"){
                    viewModel.start()
                }.buttonStyle(.borderedProminent)
                
                Button("Stop"){
                    viewModel.stop()
                }
                .colorInvert()
                .buttonStyle(.bordered)
            }
            //homework-- if text is "phone level" change backgrond color to green, if text phone not level changr color to red
            Text(viewModel.almostLeveled()).bold()
            
            VStack{
                Text("Acceleration")
                Text("X: \(viewModel.accelX)")
                Text("Y: \(viewModel.accelY)")
                Text("Z: \(viewModel.accelZ)")
            }
            VStack{
                Text("Gyroscope")
                Text("X: \(viewModel.gyroX)")
                Text("Y: \(viewModel.gyroY)")
                Text("Z: \(viewModel.gyroZ)")
            }
        }.onDisappear{
            viewModel.stop()
        }
    }
}
