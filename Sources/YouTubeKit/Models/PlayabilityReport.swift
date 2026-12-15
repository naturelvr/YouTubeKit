//
//  PlayabilityReport.swift
//  YouTubeKit
//

import Foundation

/// What one source (the watch page or one InnerTube client) said about a video's playability.
/// Collected during extraction and kept even when extraction throws, so callers can tell
/// apart e.g. a bot check, a region block and a real age restriction.
@available(iOS 13.0, watchOS 6.0, tvOS 13.0, macOS 10.15, *)
public struct PlayabilityReport: Sendable, Equatable {
    /// "watchPage" or the client type, e.g. "tvSamsung", "webCreator".
    public let source: String
    /// e.g. "OK", "UNPLAYABLE", "LOGIN_REQUIRED", "ERROR"; nil if not reported.
    public let status: String?
    public let reason: String?
    public let subreason: String?
    /// Whether the response contained streaming data.
    public let hasStreams: Bool
    /// Set when the request itself failed (no response to read).
    public let requestError: String?
    /// Milliseconds from sending the request until the response was decoded (or the request failed).
    public let responseMs: Int?
    /// Number of ads that play before the content.
    public let prerollAdCount: Int
    /// Seconds the streams of this response are held back for those ads; the value `Stream.availableAt` uses.
    public let prerollWait: TimeInterval
    /// Itags of all formats the response returned (before dubbed audio is filtered out), sorted.
    public let itags: [Int]
}
