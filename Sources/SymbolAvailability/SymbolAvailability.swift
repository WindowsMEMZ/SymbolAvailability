//===---*- SymbolAvailability -*-------------------------------------------===//
//
// SymbolAvailability.swift
//
// This source file is part of the Greatdori! open source project
//
// Copyright (c) 2026 WindowsMEMZ
// Licensed under the MIT License
//
//===----------------------------------------------------------------------===//

/// A value that represents the name of a SF Symbol.
public struct SFSymbol: Sendable {
    /// Name of this symbol.
    public let name: String
    
    public init(named name: String) {
        self.name = name
    }
}

#if canImport(UIKit)

import UIKit

extension UIImage {
    /// Creates an image object that contains a system symbol image.
    ///
    /// - Parameter name: The name of the system symbol image.
    /// - Returns:
    ///     The object containing the specified symbol image, or `nil` if no suitable image was found.
    ///
    /// Use this method to retrieve system-defined symbol images.
    /// To retrieve a custom symbol image you store in an asset catalog,
    /// use the `init(named:)` method instead.
    ///
    /// This method checks the system caches for an image with the name you specify
    /// and returns the variant of that image that’s best suited for the main screen.
    ///
    /// If a matching image object isn’t in the cache,
    /// this method creates the image from the specified system symbol image.
    /// The system may purge cached image data at any time to free up memory.
    /// Purging occurs only for unused images that are in the cache.
    ///
    /// To look up the names of system symbol images,
    /// download the SF Symbols app from
    /// [Apple Design Resources](https://developer.apple.com/design/resources/).
    @available(iOS 13.0, *)
    @inlinable
    public convenience init?(systemName name: SFSymbol) {
        self.init(systemName: name.name)
    }
    
    /// Creates an image object that contains a system symbol image.
    ///
    /// - Parameters:
    ///     - name: The name of the system symbol image.
    ///     - configuration: The image configuration the system applies to the image.
    /// - Returns:
    ///     The object containing the specified symbol image, or `nil` if no suitable image was found.
    ///
    /// Use this method to retrieve system-defined symbol images.
    /// To retrieve a custom symbol image you store in an asset catalog,
    /// use the `init(named:in:with:)` method instead.
    ///
    /// This method checks the system caches for an image with the name you specify
    /// and returns the variant of that image that’s best suited for the main screen.
    ///
    /// If a matching image object isn’t in the cache,
    /// this method creates the image from the specified system symbol image.
    /// The system may purge cached image data at any time to free up memory.
    /// Purging occurs only for unused images that are in the cache.
    ///
    /// To look up the names of system symbol images,
    /// download the SF Symbols app from
    /// [Apple Design Resources](https://developer.apple.com/design/resources/).
    @available(iOS 13.0, *)
    @inlinable
    public convenience init?(
        systemName name: SFSymbol,
        withConfiguration configuration: UIImage.Configuration?
    ) {
        self.init(systemName: name.name, withConfiguration: configuration)
    }
    
    /// Creates an image object that contains a system symbol image.
    ///
    /// - Parameters:
    ///     - name: The name of the system symbol image.
    ///     - traitCollection: The traits associated with the intended environment for the image.
    ///         Use this parameter to ensure that the correct variant of the image is loaded.
    ///         If you specify nil, this method uses the traits associated with the main screen.
    /// - Returns:
    ///     The object containing the specified symbol image, or `nil` if no suitable image was found.
    ///
    /// Use this method to retrieve system-defined symbol images.
    /// To retrieve a custom symbol image you store in an asset catalog,
    /// use the `init(named:)` method instead.
    ///
    /// This method checks the system caches for an image with the name you specify
    /// and returns the variant of that image that’s best suited for the main screen.
    ///
    /// If a matching image object isn’t in the cache,
    /// this method creates the image from the specified system symbol image.
    /// The system may purge cached image data at any time to free up memory.
    /// Purging occurs only for unused images that are in the cache.
    ///
    /// To look up the names of system symbol images,
    /// download the SF Symbols app from
    /// [Apple Design Resources](https://developer.apple.com/design/resources/).
    @available(iOS 13.0, *)
    @inlinable
    public convenience init?(
        systemName name: SFSymbol,
        compatibleWith traitCollection: UITraitCollection?
    ) {
        self.init(systemName: name.name, compatibleWith: traitCollection)
    }
    
    /// Creates an image object that contains a system symbol image.
    ///
    /// - Parameters:
    ///     - name: The name of the system symbol image.
    ///     - variableValue: The value the system uses to customize the image content, between 0 and 1.
    ///     - configuration: The image configuration the system applies to the image.
    /// - Returns:
    ///     The object containing the specified symbol image, or `nil` if no suitable image was found.
    ///
    /// Use this method to retrieve system-defined symbol images.
    /// To retrieve a custom symbol image you store in an asset catalog,
    /// use the `init(named:in:variableValue:configuration:)` method instead.
    ///
    /// This method checks the system caches for an image with the name you specify
    /// and returns the variant of that image that’s best suited for the main screen.
    ///
    /// If a matching image object isn’t in the cache,
    /// this method creates the image from the specified system symbol image.
    /// The system may purge cached image data at any time to free up memory.
    /// Purging occurs only for unused images that are in the cache.
    ///
    /// To look up the names of system symbol images,
    /// download the SF Symbols app from
    /// [Apple Design Resources](https://developer.apple.com/design/resources/).
    @available(iOS 16.0, tvOS 16.0, watchOS 9.0, *)
    @inlinable
    public convenience init?(
        systemName name: SFSymbol,
        variableValue: Double,
        configuration: UIImage.Configuration? = nil
    ) {
        self.init(
            systemName: name.name,
            variableValue: variableValue,
            configuration: configuration
        )
    }
}

#endif // canImport(UIKit)

#if canImport(AppKit)

import AppKit

extension NSImage {
    /// Creates a system symbol image with the specified name and value
    /// @param name A name from the system’s SF Symbols catalog
    /// @param description The image’s accessibility description.
    ///     This description is used automatically by interface elements that display images.
    ///     Like all accessibility descriptions, use a short localized string that does not
    ///     include the name of the interface element. For instance, “delete” rather than “delete button”.
    @available(macOS 11.0, *)
    @inlinable
    public convenience init?(
        systemSymbolName name: SFSymbol,
        accessibilityDescription description: String?
    ) {
        self.init(
            systemSymbolName: name.name,
            accessibilityDescription: description
        )
    }

    /// Creates a system symbol image with the specified name and value.
    /// The @c value argument is only accommodated if the symbol supports variable rendering.
    /// @param name A name from the system’s SF Symbols catalog
    /// @param value The value represented by the symbol.
    ///     The value should be between 0 and 1 inclusive ([0,1]).
    /// @param description The image’s accessibility description.
    ///     This description is used automatically by interface elements that display images.
    ///     Like all accessibility descriptions, use a short localized string that does not
    ///     include the name of the interface element. For instance, “delete” rather than “delete button”.
    /// @note Values less than 0 or greater than 1 will be clamped to 0 and 1, respectively.
    @available(macOS 13.0, *)
    @inlinable
    public convenience init?(
        systemSymbolName name: SFSymbol,
        variableValue value: Double,
        accessibilityDescription description: String?
    ) {
        self.init(
            systemSymbolName: name.name,
            variableValue: value,
            accessibilityDescription: description
        )
    }
}

#endif // canImport(AppKit)

#if canImport(SwiftUI)

import SwiftUI

extension Image {
    /// Creates a system symbol image.
    ///
    /// This initializer creates an image using a system-provided symbol. Use
    /// [SF Symbols](https://developer.apple.com/design/resources/#sf-symbols)
    /// to find symbols and their corresponding names.
    ///
    /// To create a custom symbol image from your app's asset catalog, use
    /// ``Image/init(_:bundle:)`` instead.
    ///
    /// - Parameters:
    ///   - systemName: The name of the system symbol image.
    ///     Use the SF Symbols app to look up the names of system symbol images.
    @available(macOS 11.0, *)
    @inlinable
    public init(systemName: SFSymbol) {
        self.init(systemName: systemName.name)
    }
    
    /// Creates a system symbol image with a variable value.
    ///
    /// This initializer creates an image using a system-provided symbol. The
    /// rendered symbol may alter its appearance to represent the value
    /// provided in `variableValue`. Use
    /// [SF Symbols](https://developer.apple.com/design/resources/#sf-symbols)
    /// (version 4.0 or later) to find system symbols that support variable
    /// values and their corresponding names.
    ///
    /// The following example shows the effect of creating the `"chart.bar.fill"`
    /// symbol with different values.
    ///
    ///     HStack{
    ///         Image(systemName: "chart.bar.fill", variableValue: 0.3)
    ///         Image(systemName: "chart.bar.fill", variableValue: 0.6)
    ///         Image(systemName: "chart.bar.fill", variableValue: 1.0)
    ///     }
    ///     .font(.system(.largeTitle))
    ///
    /// ![Three instances of the bar chart symbol, arranged horizontally.
    /// The first fills one bar, the second fills two bars, and the last
    /// symbol fills all three bars.](Image-3)
    ///
    /// To create a custom symbol image from your app's asset
    /// catalog, use ``Image/init(_:variableValue:bundle:)`` instead.
    ///
    /// - Parameters:
    ///   - systemName: The name of the system symbol image.
    ///     Use the SF Symbols app to look up the names of system
    ///     symbol images.
    ///   - variableValue: An optional value between `0.0` and `1.0` that
    ///     the rendered image can use to customize its appearance, if
    ///     specified. If the symbol doesn't support variable values, this
    ///     parameter has no effect. Use the SF Symbols app to look up which
    ///     symbols support variable values.
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    @inlinable
    public init(systemName: SFSymbol, variableValue: Double?) {
        self.init(systemName: systemName.name, variableValue: variableValue)
    }
    
    /// SPI for internal clients to access internal system symbols.
    @inlinable
    public init(_internalSystemName systemName: SFSymbol) {
        self.init(_internalSystemName: systemName.name)
    }
    
    /// SPI for internal clients to access internal system symbols.
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    @inlinable
    public init(
        _internalSystemName systemName: SFSymbol,
        variableValue: Double?
    ) {
        self.init(
            _internalSystemName: systemName.name,
            variableValue: variableValue
        )
    }
}

#endif // canImport(SwiftUI)
