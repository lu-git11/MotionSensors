//
//  MotionVM.swift
//  MotionSensors
//
//  Created by jeffrey lullen on 5/14/26.
//

import Foundation
import Combine

class MotionVM: ObservableObject{
    @Published var accelX: Double = 0
    @Published var accelY: Double = 0
    @Published var accelZ: Double = 0
    
    @Published var gyroX: Double = 0
    @Published var gyroY: Double = 0
    @Published var gyroZ: Double = 0
    
    @Published var isRunning: Bool = false
    
    var motion: MotionService = MotionService()
    
    func start(){
        if isRunning == true {
            return
        }
        motion.startGettingValues(onAccel:{
            (x:Double, y:Double, z:Double) in
            self.accelX = x
            self.accelY = y
            self.accelZ = z
            
        } , onGyro: {(x:Double,y:Double,z:Double) in
            self.gyroX = x
            self.gyroY = y
            self.gyroZ = z
            }
        )
    }
    func stop(){
        motion.stop()
        isRunning = false
    }
    func almostLeveled()->String{
        let xAbs = abs(accelX)
        let yAbs = abs(accelY)
        
        if xAbs < 0.1 && yAbs < 0.1{
            return "Phone is level"
        }else{
            return "Phone is not level"
        }
    }
}
