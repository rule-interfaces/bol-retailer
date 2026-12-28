import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioTracks: Hashable, Sendable, JSON.Coded {
        @Named("discNumber")
        public var discNumber: String?
        @Named("trackNumber")
        public var trackNumber: String?
        @Named("discSide")
        public var discSide: String?
        public var title: String?
        @Named("artistName")
        public var artistName: String?
        @Named("playTime")
        public var playTime: String?
        @Named("clipUrl")
        public var clipUrl: String?
        @Named("clipType")
        public var clipType: String?

        public init(
            discNumber: String? = nil,
            trackNumber: String? = nil,
            discSide: String? = nil,
            title: String? = nil,
            artistName: String? = nil,
            playTime: String? = nil,
            clipUrl: String? = nil,
            clipType: String? = nil
        ) {
            self.discNumber = discNumber
            self.trackNumber = trackNumber
            self.discSide = discSide
            self.title = title
            self.artistName = artistName
            self.playTime = playTime
            self.clipUrl = clipUrl
            self.clipType = clipType
        }
    }
}
