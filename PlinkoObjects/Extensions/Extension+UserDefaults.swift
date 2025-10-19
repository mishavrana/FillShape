import Foundation

extension UserDefaults {
    
    static var user: User {
        get {
            let data = UserDefaults.standard.data(forKey: "user")
            if let data {
                let user = try? JSONDecoder().decode(User.self, from: data)
                if let user { return user }
            }
            return User(name: "User Name")
        }
        
        set {
            if let data = try? JSONEncoder().encode(newValue) {
                UserDefaults.standard.set(data, forKey: "user")
            }
        }
    }
    
//    static var openLevels: [LevelType: LevelState] {
//        get {
//            guard let data = UserDefaults.standard.data(forKey: "openLevels") else { return [.box : .active] }
//            
//            let decoded = try? JSONDecoder().decode([Int: String].self, from: data)
//            
//            return decoded?.reduce(into: [LevelType: LevelState]()) { result, element in
//                if
//                    let levelType = LevelType(rawValue: element.key),
//                    let levelState = LevelState(rawValue: element.value)
//                {
//                    result[levelType] = levelState
//                }
//            } ?? [.box : .active]
//        }
//        
//        set {
//            let encoded = newValue.reduce(into: [Int: String]()) { result, element in
//                result[element.key.rawValue] = element.value.rawValue
//            }
//            if let data = try? JSONEncoder().encode(encoded) {
//                UserDefaults.standard.set(data, forKey: "openLevels")
//            }
//        }
//    }
    
    static var nextBonus: Int {
        get { UserDefaults.standard.integer(forKey: "nextBonus") }
        set { UserDefaults.standard.setValue(newValue, forKey: "nextBonus") }
    }
    
    static var bonusClaimedDate: Date? {
        get { UserDefaults.standard.object(forKey: "bonusClaimedDate") as? Date }
        set { UserDefaults.standard.setValue(newValue, forKey: "bonusClaimedDate") }
    }
    
    static var openLevels: [LevelType] {
        get {
            guard let data = UserDefaults.standard.data(forKey: "openLevels") else { return [] }
            let intLevels = try? JSONDecoder().decode([Int].self, from: data)
            return (intLevels ?? []).compactMap { LevelType(rawValue: $0) }
        }
        
        set {
            let intLevels = newValue.map { $0.rawValue }
            let data = try? JSONEncoder().encode(intLevels)
            UserDefaults.standard.setValue(data, forKey: "openLevels")
        }
    }
    
    // MARK: - CREDENTIALS
    
    static var accessToken: String? {
        get { UserDefaults.standard.string(forKey: "accessToken") }
        set { UserDefaults.standard.setValue(newValue, forKey: "accessToken") }
    }
    
    static var playerId: String? {
        get { UserDefaults.standard.value(forKey: "playerId") as? String }
        set { UserDefaults.standard.setValue(newValue, forKey: "playerId") }
    }
    
    // MARK: - ANALITICS
    
    static var pointsEarned: Int {
        get { UserDefaults.standard.integer(forKey: "coinsEarned") }
        set { UserDefaults.standard.setValue(newValue, forKey: "coinsEarned")}
    }
    
    static var successfullyCompletedQuizes: Int {
        get { UserDefaults.standard.integer(forKey: "successfullyCompletedQuizes") }
        set { UserDefaults.standard.setValue(newValue, forKey: "successfullyCompletedQuizes")}
    }
    
    static var quizesLeftIncompleted: Int {
        get { UserDefaults.standard.integer(forKey: "quizesLeftIncompleted") }
        set { UserDefaults.standard.setValue(newValue, forKey: "quizesLeftIncompleted")}
    }
    
    static var questionsAsked: Int {
        get { UserDefaults.standard.integer(forKey: "questionsAsked") }
        set { UserDefaults.standard.setValue(newValue, forKey: "questionsAsked")}
    }
}
