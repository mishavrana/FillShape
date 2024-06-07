import Foundation
import Combine

class CountdownTimer {
    private var startDate: Date?
    private var endDate: Date?
    private var originalSeconds: Double
    private var timerCounter = 0
    
    private(set) var timer: Timer.TimerPublisher? = Timer.publish(every: 1, on: .main, in: .common)
    private(set) var subscribtions = Set<AnyCancellable>()
    
    init(seconds: Double) {
        // Seconds left to something
        self.originalSeconds = seconds
    }
    
    
    func start(onStart: ((Date) -> ())? = nil, onEnded: (() -> ())? = nil) {
        // Setting the start date of the timer
        self.startDate = Date()
        
        guard let startDate else { return }
        
        // Performing something on start of the timer
        if let onStart { onStart(startDate) }
        
        // Adding seconds to start date which is now means how much we need to count down
        self.endDate = Calendar.current.date(byAdding: .second, value: Int(originalSeconds), to: startDate)!
        
        timer?.autoconnect()
            .sink { [weak self] _ in
                // Update this value to update the timer
                self?.timerCounter += 1
                
                // Serch how much time gone from start of the timer
                // We need to compare this value with original seconds every second timer publishes
                let timeIntervalSinceStartDate = startDate.timeIntervalSinceNow
                
                guard let originalSeconds = self?.originalSeconds else { return }
                
                if abs(timeIntervalSinceStartDate) >= Double(originalSeconds) {
                    self?.subscribtions.removeAll()
                    self?.timer = nil
                    
                    // Perform on action on counting down finishes
                    if let onEnded { DispatchQueue.main.async { onEnded() } }
                }
            }.store(in: &subscribtions)
    }
    
    func finish() {
        subscribtions.removeAll()
        timer = nil
    }
    
    func timeLeft() -> Int {
        guard let endDate else { return 0 }
        
        let currentDate = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.second], from: currentDate, to: endDate)
        
        return abs(components.second ?? 0)
    }
    
    func timeLeftMS() -> (minutes: Int, seconds: Int) {
        guard let endDate else { return (0, 0) }
        
        let currentDate = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.minute, .second], from: currentDate, to: endDate)
        
        let minutes = abs(components.minute ?? 0)
        let seconds = abs(components.second ?? 0)
        
        return (minutes, seconds)
    }
    
    func timeLeftHMS() -> (hours: Int, minutes: Int, seconds: Int) {
        guard let endDate else { return (0, 0, 0) }
        
        let currentDate = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute, .second], from: currentDate, to: endDate)

        let hours = abs(components.hour ?? 0)
        let minutes = abs(components.minute ?? 0)
        let seconds = abs(components.second ?? 0)

        return (hours, minutes, seconds)
    }
    
    func formatNumber(_ number: Int) -> String {
        (0...9).contains(number) ? "0\(number)" : "\(number)"
    }
}
