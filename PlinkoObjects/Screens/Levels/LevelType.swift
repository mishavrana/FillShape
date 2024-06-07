import Foundation

enum LevelType: Int {
    /// Предмет: Маленькая коробка
    case box = 1
    /// Предмет: Большой ящик
    case bigBox
    ///Предмет: Стеклянная бутылка
    case glassBottle
    /// Предмет: цветочный горшок
    case flowerPot
    /// Предмет: Ваза
    case vase
    ///Предмет: Туфля
    case shoe
    ///Предмет: Очки для плавания
    case swimmingGoggoles
    /// Предмет: Песочные часы
    case hourGlass
    ///Предмет: Гитара
    case guitar
    /// Предмет: Шлем астронавта
    case spaceHalmet
}

extension LevelType: CaseIterable { }
