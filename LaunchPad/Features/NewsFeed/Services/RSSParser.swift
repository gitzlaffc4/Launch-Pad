import Foundation

final class RSSParser: NSObject, XMLParserDelegate {
    private var items: [RSSItem] = []
    private var feedTitle = ""
    private var currentElement = ""
    private var currentTitle = ""
    private var currentDescription = ""
    private var currentLink = ""
    private var currentPubDate = ""
    private var isInsideItem = false
    private var isInsideChannel = false

    private let dateFormatters: [DateFormatter] = {
        let formats = [
            "EEE, dd MMM yyyy HH:mm:ss Z",
            "EEE, dd MMM yyyy HH:mm:ss zzz",
            "yyyy-MM-dd'T'HH:mm:ssZ",
            "yyyy-MM-dd'T'HH:mm:ss.SSSZ",
            "yyyy-MM-dd HH:mm:ss",
        ]
        return formats.map { format in
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = format
            return formatter
        }
    }()

    func parse(data: Data, feedName: String) -> [RSSItem] {
        items = []
        feedTitle = feedName
        let parser = XMLParser(data: data)
        parser.delegate = self
        parser.parse()
        return items
    }

    // MARK: - XMLParserDelegate

    func parser(_ parser: XMLParser, didStartElement elementName: String,
                namespaceURI: String?, qualifiedName: String?,
                attributes: [String: String] = [:]) {
        currentElement = elementName

        if elementName == "channel" || elementName == "feed" {
            isInsideChannel = true
        }

        if elementName == "item" || elementName == "entry" {
            isInsideItem = true
            currentTitle = ""
            currentDescription = ""
            currentLink = ""
            currentPubDate = ""
        }

        // Atom link handling
        if elementName == "link", isInsideItem, let href = attributes["href"] {
            currentLink = href
        }
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        if isInsideItem {
            switch currentElement {
            case "title":
                currentTitle += string
            case "description", "summary", "content":
                currentDescription += string
            case "link":
                currentLink += string
            case "pubDate", "published", "updated":
                currentPubDate += string
            default:
                break
            }
        } else if isInsideChannel && currentElement == "title" {
            feedTitle += string
        }
    }

    func parser(_ parser: XMLParser, didEndElement elementName: String,
                namespaceURI: String?, qualifiedName: String?) {
        if elementName == "item" || elementName == "entry" {
            let pubDate = parseDate(currentPubDate.trimmed)

            let item = RSSItem(
                title: currentTitle.trimmed,
                description: currentDescription.trimmed.strippingHTML,
                link: currentLink.trimmed,
                pubDate: pubDate,
                feedTitle: feedTitle.trimmed
            )
            items.append(item)
            isInsideItem = false
        }

        if elementName == "channel" || elementName == "feed" {
            isInsideChannel = false
        }
    }

    private func parseDate(_ string: String) -> Date? {
        for formatter in dateFormatters {
            if let date = formatter.date(from: string) {
                return date
            }
        }
        return nil
    }
}
