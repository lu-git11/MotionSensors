//
//  MotionService.swift
//  MotionSensors
//
//  Created by jeffrey lullen on 5/14/26.
//

import Foundation
import CoreMotion


class MotionService {
    private let motionManager: CMMotionManager = CMMotionManager()
    
    func startGettingValues(
        onAccel:@escaping ( Double,Double,Double ) -> Void,
        onGyro:@escaping ( Double,Double,Double ) -> Void
    ){
        if self.motionManager.isAccelerometerAvailable == true {
            self.motionManager.accelerometerUpdateInterval = 0.1
            let accelerometerHandler:(CMAccelerometerData?,Error?) -> Void = { data,error in
                if let safeData:CMAccelerometerData = data {
                    let x:Double = safeData.acceleration.x
                    let y:Double = safeData.acceleration.y
                    let z:Double = safeData.acceleration.z
                    
                    onAccel(x,y,z)
                }
            }
            self.motionManager.startAccelerometerUpdates(to: .main, withHandler: accelerometerHandler)
        }
        
        if self.motionManager.isGyroAvailable == true{
            self.motionManager.gyroUpdateInterval = 0.1
            self.motionManager.startGyroUpdates(to: .main) { data, error in
                if let safeData:CMGyroData = data {
                    let x:Double = safeData.rotationRate.x
                    let y:Double = safeData.rotationRate.y
                    let z:Double = safeData.rotationRate.z
                    
                    onGyro(x,y,z)
                }
            }
        }
    }
    func stop(){
        self.motionManager.stopAccelerometerUpdates()
        self.motionManager.stopGyroUpdates()
    }
}
