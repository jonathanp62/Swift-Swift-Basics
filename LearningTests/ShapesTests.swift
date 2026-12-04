//
//  ShapesTests.swift
//  LearningTests
//
//  Created by Jonathan Parker on 12/4/26.
//

import Foundation
import Testing

/// Tests for the Square class
@Suite("Square")
struct SquareTests {

    @Test func areaIsSideLengthSquared() {
        let square = Square(sideLength: 4.0, name: "test square")

        #expect(square.area() == 16.0)
        #expect(square.numberOfSides == 4)
        #expect(square.name == "test square")
    }
}

/// Tests for the Circle class
@Suite("Circle")
struct CircleTests {

    @Test func areaIsPiRSquared() {
        let circle = Circle(radius: 2.0, name: "test circle")

        // Floating point math needs a tolerance instead of ==
        #expect(abs(circle.area() - .pi * 4.0) < 0.0001)
        #expect(circle.numberOfSides == 0)
    }
}

/// Tests for the EquilateralTriangle class
@Suite("EquilateralTriangle")
struct EquilateralTriangleTests {

    @Test func perimeterGetterIsThreeTimesSideLength() {
        let triangle = EquilateralTriangle(sideLength: 5.0, name: "test triangle")

        #expect(triangle.perimeter == 15.0)
        #expect(triangle.numberOfSides == 3)
    }

    /// Setting the perimeter mutates sideLength — worth pinning down
    @Test func perimeterSetterUpdatesSideLength() {
        let triangle = EquilateralTriangle(sideLength: 3.0, name: "test triangle")

        triangle.perimeter = 12.0

        #expect(triangle.sideLength == 4.0)
    }
}

/// Tests for the TriangleAndSquare class
@Suite("TriangleAndSquare")
struct TriangleAndSquareTests {

    @Test func initializerKeepsSideLengthsInSync() {
        let both = TriangleAndSquare(size: 5.0, name: "test")

        #expect(both.triangle.sideLength == 5.0)
        #expect(both.square.sideLength == 5.0)
    }

    /// The willSet observer propagates the new triangle's size to the square
    @Test func settingTriangleUpdatesSquareSideLength() {
        let both = TriangleAndSquare(size: 5.0, name: "test")

        both.triangle = EquilateralTriangle(sideLength: 9.0, name: "test")

        #expect(both.square.sideLength == 9.0)
    }

    /// ...and vice versa
    @Test func settingSquareUpdatesTriangleSideLength() {
        let both = TriangleAndSquare(size: 5.0, name: "test")

        both.square = Square(sideLength: 2.0, name: "test")

        #expect(both.triangle.sideLength == 2.0)
    }
}
