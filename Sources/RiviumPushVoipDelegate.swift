import Foundation

/// Delegate protocol for RiviumPushVoip SDK callbacks
public protocol RiviumPushVoipDelegate: AnyObject {
    /// Called when user accepts an incoming call
    func voip(_ voip: RiviumPushVoip, didAcceptCall callData: VoipCallData)

    /// Called when user declines an incoming call
    func voip(_ voip: RiviumPushVoip, didDeclineCall callData: VoipCallData)

    /// Called when call times out (not answered)
    func voip(_ voip: RiviumPushVoip, didTimeoutCall callData: VoipCallData)

    /// Called when an error occurs
    func voip(_ voip: RiviumPushVoip, didFailWithError error: String)

    /// Called when an incoming call is received but CallKit is unavailable (e.g. China).
    /// The app should show its own custom incoming call UI.
    func voip(_ voip: RiviumPushVoip, didReceiveIncomingCall callData: VoipCallData)
}

// Default implementations (optional methods)
public extension RiviumPushVoipDelegate {
    func voip(_ voip: RiviumPushVoip, didDeclineCall callData: VoipCallData) {}
    func voip(_ voip: RiviumPushVoip, didTimeoutCall callData: VoipCallData) {}
    func voip(_ voip: RiviumPushVoip, didFailWithError error: String) {}
    func voip(_ voip: RiviumPushVoip, didReceiveIncomingCall callData: VoipCallData) {}
}
