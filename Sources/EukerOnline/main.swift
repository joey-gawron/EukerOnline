// Main file for the project
// Starting the game loop here, drawing the main page and starting other parts of the game

// Card enumerations

enum CardType {
  case NINE
  case TEN
  case JACK
  case QUEEN
  case KING
  case ACE
}

enum CardHouse {
  case SPADES
  case HEARTS
  case DIAMONDS
  case CLUBS
}

struct Card {
  let cHouse: CardHouse
  let cType: CardType
  func printMe() {
    print("my house \(cHouse) my val \(cType)")
  }
}

// Deck creation and randomization data

// deck to deal cards from
var currentDeck: [Card] = []

// player hands
var playerACards: [Card] = []
var playerBCards: [Card] = []
var playerCCards: [Card] = []
var playerDCards: [Card] = []

// all valid cards
let allValidCards: [Card] = [
  // Clubs
  Card(cHouse: CardHouse.CLUBS, cType: CardType.NINE),
  Card(cHouse: CardHouse.CLUBS, cType: CardType.TEN),
  Card(cHouse: CardHouse.CLUBS, cType: CardType.JACK),
  Card(cHouse: CardHouse.CLUBS, cType: CardType.QUEEN),
  Card(cHouse: CardHouse.CLUBS, cType: CardType.KING),
  Card(cHouse: CardHouse.CLUBS, cType: CardType.ACE),
  // Hearts
  Card(cHouse: CardHouse.HEARTS, cType: CardType.NINE),
  Card(cHouse: CardHouse.HEARTS, cType: CardType.TEN),
  Card(cHouse: CardHouse.HEARTS, cType: CardType.JACK),
  Card(cHouse: CardHouse.HEARTS, cType: CardType.QUEEN),
  Card(cHouse: CardHouse.HEARTS, cType: CardType.KING),
  Card(cHouse: CardHouse.HEARTS, cType: CardType.ACE),
  // Spades
  Card(cHouse: CardHouse.SPADES, cType: CardType.NINE),
  Card(cHouse: CardHouse.SPADES, cType: CardType.TEN),
  Card(cHouse: CardHouse.SPADES, cType: CardType.JACK),
  Card(cHouse: CardHouse.SPADES, cType: CardType.QUEEN),
  Card(cHouse: CardHouse.SPADES, cType: CardType.KING),
  Card(cHouse: CardHouse.SPADES, cType: CardType.ACE),
  // Diamonds
  Card(cHouse: CardHouse.DIAMONDS, cType: CardType.NINE),
  Card(cHouse: CardHouse.DIAMONDS, cType: CardType.TEN),
  Card(cHouse: CardHouse.DIAMONDS, cType: CardType.JACK),
  Card(cHouse: CardHouse.DIAMONDS, cType: CardType.QUEEN),
  Card(cHouse: CardHouse.DIAMONDS, cType: CardType.KING),
  Card(cHouse: CardHouse.DIAMONDS, cType: CardType.ACE),
]

struct Player {
  var hand: [Card]
  var isDealer: Bool = false
  // Plays card removing it from the hand
  mutating func playCard() {
    print("TODO")
  }
  mutating func toggleDeal() {
    self.isDealer = !self.isDealer
  }
}
struct GameState {
  var playerA: Player = Player(hand: [])
  var playerB: Player = Player(hand: [])
  var playerC: Player = Player(hand: [])
  var playerD: Player = Player(hand: [])
  var remainingDeck: [Card] = []
  var teamACScore = 0
  var teamBDScore = 0

}

func createAndShuffleDeck(gs: inout GameState, debug: Bool) {
  var _cards = allValidCards
  currentDeck.removeAll()
  var _handA: [Card] = Array.init()
  var _handB: [Card] = Array.init()
  var _handC: [Card] = Array.init()
  var _handD: [Card] = Array.init()
  for idx in 0...19 {
    let randomidx = Int.random(in: 0..<_cards.count)
    // getting random card and removing it
    let currentCard = _cards[randomidx]
    currentDeck.append(currentCard)
    _cards.remove(at: randomidx)

    // Hand dealing
    switch idx {
    case 0..<5:
      _handA.append(currentCard)
    case 5..<10:
      _handB.append(currentCard)
    case 10..<15:
      _handC.append(currentCard)
    case 15..<20:
      _handD.append(currentCard)
    default:
      print("we shouldn't be here")
    }
  }
  if debug {
    let res = [_handA, _handB, _handC, _handD]
    var _idx = 0
    for hand in res {
      print("I am player \(_idx)")
      for card in hand {
        card.printMe()
      }
      _idx += 1
    }
  }

  gs.playerA.hand = _handA
  gs.playerB.hand = _handB
  gs.playerC.hand = _handC
  gs.playerD.hand = _handD
  gs.remainingDeck = _cards
  //return res
}

func playRound(gs: inout GameState) {
  // creating the player array which is rotated through while playing
  var playersArray: [Player] = [gs.playerA, gs.playerB, gs.playerC, gs.playerD]
  playersArray = rotateArray(array: playersArray)
  playersArray = rotateArray(array: playersArray)

}

/// A description
/// Rotates what the array of players is
func rotateArray(array: [Player]) -> [Player] {
  var newArray: [Player] = array
  let firstPlayer = array[0]
  var idx = 0
  while idx < 3 {
    newArray.insert(array[idx + 1], at: idx)
    idx = idx + 1
  }
  newArray[3] = firstPlayer
  // Array rotated
  // printing arrays
  print("Before rotate \(array[0].hand[0]) After rotate:\(newArray[0].hand[0])")
  print()
  return newArray

}
// Main function / action loop
func main() {
  // Initing game state
  var myGS = GameState()
  // Creation of the game loop
  createAndShuffleDeck(gs: &myGS, debug: false)
  // Determine the suit loop

  // play hand
  playRound(gs: &myGS)

  // award points

  // Wining text
  if myGS.teamACScore >= 10 {
    print("team AC wins")
  } else {
    print("team BD wins")
  }
}

// Entry point
main()
