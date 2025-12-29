import SwiftUI
import Foundation

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundColor(.accentColor)
            Text("Hello, world!")
        }
        .onAppear {
            runDemo()
        }
    }
    
    
    enum JobPosition: String {
        case developer = "Розробник"
        case designer = "Дизайнер"
        case manager = "Менеджер"
    }
    
    struct Address {
        var street: String
        var city: String
        var postalCode: Int?
    }
    
    class Person {
        var firstName: String
        var lastName: String?
        var age: Int?
        
        init(firstName: String, lastName: String? = nil, age: Int? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.age = age
        }
        
        func displayFullInfo() {
            let lName = lastName ?? "(прізвище не вказано)"
            let personAge = age != nil ? "\(age!) років" : "(вік невідомий)"
            print("Ім'я: \(firstName), Прізвище: \(lName), Вік: \(personAge)")
        }
        
        func greet() {
            let welcomePart = lastName != nil ? "Вітаємо, \(firstName) \(lastName!)!" : "Привіт, \(firstName)!"
            if let age = age {
                print("\(welcomePart) Нам відомо, що вам \(age).")
            } else {
                print("\(welcomePart) Раді вас бачити!")
            }
        }
    }
    
    func greetPerson(person: Person) {
        person.greet()
    }
    
    class Employee: Person {
        var position: JobPosition
        var address: Address
        
        init(firstName: String, lastName: String? = nil, age: Int? = nil, position: JobPosition, address: Address) {
            self.position = position
            self.address = address
            super.init(firstName: firstName, lastName: lastName, age: age)
        }
        
        override func displayFullInfo() {
            super.displayFullInfo()
            print("Посада: \(position.rawValue). Адреса: \(address.city), вул. \(address.street)")
        }
    }
    
    
    func runDemo() {
        print("--- Результати виконання завдання ---")
        
        let officeAddress = Address(street: "Хрещатик 1", city: "Київ", postalCode: 01001)
        
        let simplePerson = Person(firstName: "Олексій", age: 25)
        simplePerson.displayFullInfo()
        greetPerson(person: simplePerson)
        
        print("\n--- Інформація про співробітника ---")
        
        let developer = Employee(
            firstName: "Микола",
            lastName: "Бабак",
            age: 20,
            position: .developer,
            address: officeAddress
        )
        
        developer.displayFullInfo()
        developer.greet()
    }
    
}
