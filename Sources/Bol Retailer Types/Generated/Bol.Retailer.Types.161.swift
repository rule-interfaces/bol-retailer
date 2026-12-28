public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        @Named("profileId")
        public var profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        @Named("isDefault")
        public var isDefault: Bool
        @Named("workingDays")
        public var workingDays: [Bol.Retailer.WorkingDay]

        public init(profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, isDefault: Bool, workingDays: [Bol.Retailer.WorkingDay]) {
            self.profileId = profileId
            self.name = name
            self.isDefault = isDefault
            self.workingDays = workingDays
        }
    }
}
