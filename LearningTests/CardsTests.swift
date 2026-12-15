//
//  CardsTests.swift
//  LearningTests
//
//  Created by Jonathan Parker on 12/4/26.
//

import Foundation
import Testing

/// Tests for the Rank enumeration
@Suite("Rank")
struct RankTests {

    /// 14 is the special card number that means ace
    @Test func aceFromFourteen() {
        #expect(Rank(cardNumber: 14) == .ace)
    }

    /// Numbers 1...13 map directly onto the raw values.
    /// (One array of tuples pairs each input with its expectation — two separate
    /// arrays would produce a Cartesian product instead.)
    @Test("raw values round-trip", arguments: [
        (1, Rank.ace), (2, .two), (9, .nine), (10, .jack), (12, .king),
    ])
    func rawValuesRoundTrip(pair: (cardNumber: Int, expected: Rank)) {
        #expect(Rank(cardNumber: pair.cardNumber) == pair.expected)
    }

    /// Numbers outside 1...14 produce nil — note the enum has no `ten` case,
    /// so 13 is invalid too (king is raw value 12)
    @Test("invalid card numbers return nil", arguments: [0, -1, 13, 15, 100])
    func invalidCardNumbersReturnNil(cardNumber: Int) {
        #expect(Rank(cardNumber: cardNumber) == nil)
    }

    @Test func compareOrdersByRawValue() {
        #expect(Rank.two.compare(to: .king) == .orderedAscending)
        #expect(Rank.ace.compare(to: .ace) == .orderedSame)
        #expect(Rank.queen.compare(to: .jack) == .orderedDescending)
    }

    /// Face cards describe themselves by name, number cards by raw value
    @Test("simple descriptions", arguments: [
        (Rank.ace, "ace"), (.jack, "jack"), (.queen, "queen"), (.king, "king"), (.five, "5"),
    ])
    func simpleDescriptions(pair: (rank: Rank, expected: String)) {
        #expect(pair.rank.simpleDescription() == pair.expected)
    }
}

/// Tests for the Suit enumeration
@Suite("Suit")
struct SuitTests {

    @Test("suit colors", arguments: [
        (Suit.spades, "black"), (.hearts, "red"), (.diamonds, "red"), (.clubs, "black"),
    ])
    func colors(pair: (suit: Suit, expected: String)) {
        #expect(pair.suit.color() == pair.expected)
    }

    @Test func simpleDescriptions() {
        #expect(Suit.spades.simpleDescription() == "spades")
        #expect(Suit.clubs.simpleDescription() == "clubs")
    }
}

/// Tests for the Card struct
@Suite("Card")
struct CardTests {

    @Test func simpleDescriptionCombinesRankAndSuit() {
        let card = Card(rank: .ace, suit: .spades)
        #expect(card.simpleDescription() == "The ace of spades")
    }
}
