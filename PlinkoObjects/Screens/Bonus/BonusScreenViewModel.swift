import Foundation
import Combine

class BonusScreenViewModel: ObservableObject {
    @Published var rotationDegrees: Double = 0
    @Published var timeToClaimBonusLeft = "00:00:00"
    @Published var claimingAwardIsAllowed = true
    @Published var claimedAward: BonusType?
    
    var countdownTimer: CountdownTimer?
    
    var selectedElement: BonusType?
    
    var subscriptions = Set<AnyCancellable>()
    
    func setRotationDegrees() {
        let rangeOfSpeens: ClosedRange<Int> = 10...15
        let awards = BonusType.allCases
        
        let randomAmountOfFullSpeens = rangeOfSpeens.randomElement()
        let randomAward = awards.randomElement()
        
        guard let randomAmountOfFullSpeens, let randomAward else { return }
        
        self.rotationDegrees = Double(randomAward.degrees) + Double(randomAmountOfFullSpeens * 360)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 8) {[weak self] in
            // setting last speen time
            self?.setLastSpeedTime()
            
            // claiming award
            self?.claimAward(randomAward)
        }
    }
    
    private func claimAward(_ reward: BonusType) {
        self.claimedAward = reward
        switch reward {
        case .coins100:
            UserDefaults.pointsEarned += 100
        case .coins200:
            UserDefaults.pointsEarned += 200
        case .coins300:
            UserDefaults.pointsEarned += 300
        case .coins400:
            UserDefaults.pointsEarned += 400
        case .coins500:
            UserDefaults.pointsEarned += 500
        case .coins1000:
            UserDefaults.pointsEarned += 1000
        }
    }
    
    private func setLastSpeedTime() {
        UserDefaults.bonusClaimedDate = Date()
    }
    
    func startTimer() {
        if let date = UserDefaults.bonusClaimedDate {
            // timeIntervalSinceNow is the negative value
            // date is earlier than now
            // so we need to revert to positive
            let secondsLeft = (date.timeIntervalSinceNow + 24 * 60 * 60)
            
            self.countdownTimer = CountdownTimer(seconds: secondsLeft)
            self.countdownTimer?.start(onEnded:  {[weak self] in
                self?.claimingAwardIsAllowed = true
            })
            
            setFormatedTime()
            countdownTimer?.timer?.sink(receiveValue: {[weak self] _ in
                self?.setFormatedTime()
                
            }).store(in: &subscriptions)
        }
    }
    
    func setFormatedTime() {
        let timerResult = countdownTimer?.timeLeftHMS()
        if let countdownTimer, let timerResult {
            self.timeToClaimBonusLeft = "\(countdownTimer.formatNumber(timerResult.hours)):\(countdownTimer.formatNumber(timerResult.minutes)):\(countdownTimer.formatNumber(timerResult.seconds))"
        }
    }
    
    func checkClaimingAwardIsAllowed() {
        let currentDate = Date()
        let lastSpeenDate = UserDefaults.bonusClaimedDate
        if let lastSpeenDate {
            self.claimingAwardIsAllowed = currentDate.timeIntervalSince(lastSpeenDate) >= 24 * 60 * 60
        }
    }
}
