import Foundation

struct Book: CustomStringConvertible {
    let title: String
    let author: String
    let genre: String
    let yearPublished: Int
    let pageCount: Int

    var description: String {
        return "\"\(title)\" by \(author) | Genre: \(genre) | Year: \(yearPublished) | Pages: \(pageCount)"
    }
}

func readNonEmptyString(prompt: String) -> String {
    while true {
        print(prompt, terminator: " ")
        if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
           !input.isEmpty {
            return input
        }
        print("Invalid input. Please enter a non-empty value.")
    }
}

func readInt(prompt: String, min: Int? = nil, max: Int? = nil) -> Int {
    while true {
        print(prompt, terminator: " ")
        if let text = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
           let value = Int(text) {
            if let min = min, value < min {
                print("Please enter a number greater than or equal to \(min).")
                continue
            }
            if let max = max, value > max {
                print("Please enter a number less than or equal to \(max).")
                continue
            }
            return value
        }
        print("Invalid number. Please enter a valid integer.")
    }
}

func readBook(index: Int) -> Book {
    print("\nEnter details for book #\(index):")
    let title = readNonEmptyString(prompt: "Title:")
    let author = readNonEmptyString(prompt: "Author:")
    let genre = readNonEmptyString(prompt: "Genre:")
    let yearPublished = readInt(prompt: "Year published:", min: 1000, max: Calendar.current.component(.year, from: Date()))
    let pageCount = readInt(prompt: "Number of pages:", min: 1)
    return Book(title: title, author: author, genre: genre, yearPublished: yearPublished, pageCount: pageCount)
}

func sortBooks(_ books: [Book]) -> [Book] {
    return books.sorted { left, right in
        let genreComparison = left.genre.localizedCaseInsensitiveCompare(right.genre)
        if genreComparison != .orderedSame {
            return genreComparison == .orderedAscending
        }

        let titleComparison = left.title.localizedCaseInsensitiveCompare(right.title)
        if titleComparison != .orderedSame {
            return titleComparison == .orderedAscending
        }

        if left.yearPublished != right.yearPublished {
            return left.yearPublished < right.yearPublished
        }

        return left.pageCount < right.pageCount
    }
}

print("School Library Book Sorter")
let count = readInt(prompt: "How many books do you want to sort?", min: 1)

var books = [Book]()
for i in 1...count {
    books.append(readBook(index: i))
}

let sortedBooks = sortBooks(books)

print("\nSorted books:")
for book in sortedBooks {
    print(book)
}
