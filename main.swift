import Foundation

struct Book: CustomStringConvertible {
    let title: String
    let author: String
    let genre: String
    let yearPublished: Int
    let pageCount: Int

    var description: String {
        return "\(title) by \(author) | Genre: \(genre) | Year: \(yearPublished) | Pages: \(pageCount)"
    }
}

// Sort criteria:
// 1. genre (alphabetical)
// 2. title first letter / alphabetical title
// 3. year published (older first)
// 4. number of pages (fewer first)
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

// Example library
let libraryBooks: [Book] = [
    Book(title: "Mathematics Basics", author: "L. Green", genre: "Education", yearPublished: 2010, pageCount: 180),
    Book(title: "Zoo Animals", author: "A. Brooks", genre: "Science", yearPublished: 2018, pageCount: 120),
    Book(title: "A Tale of Two Cities", author: "Charles Dickens", genre: "Fiction", yearPublished: 1859, pageCount: 489),
    Book(title: "Biology Today", author: "S. Patel", genre: "Science", yearPublished: 2015, pageCount: 210),
    Book(title: "Algebra for Kids", author: "R. Jones", genre: "Education", yearPublished: 2012, pageCount: 152),
    Book(title: "World Geography", author: "M. Reed", genre: "Education", yearPublished: 2015, pageCount: 250),
    Book(title: "Cooking with Science", author: "T. Wang", genre: "Science", yearPublished: 2012, pageCount: 200),
    Book(title: "Animal Stories", author: "F. Smith", genre: "Fiction", yearPublished: 2020, pageCount: 195)
]

let sortedBooks = sortBooks(libraryBooks)

print("Sorted School Library Books:")
for book in sortedBooks {
    print(book)
}
