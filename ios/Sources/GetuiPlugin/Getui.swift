import Foundation
import GTSDK

@objc public class Getui: NSObject {
    @objc public func state() -> [String: Any] {
        let status = GeTuiSdk.status()
        var payload: [String: Any] = [
            "version": GeTuiSdk.version(),
            "status": statusName(status),
            "rawStatus": Int(status.rawValue)
        ]
        let clientId = GeTuiSdk.clientId()
        if !clientId.isEmpty {
            payload["clientId"] = clientId
        }
        return payload
    }

    public func statusName(_ status: SdkStatus) -> String {
        switch status {
        case .starting:
            return "starting"
        case .started:
            return "started"
        case .offline:
            return "offline"
        default:
            return "stopped"
        }
    }

    public func errorPayload(_ error: Error?) -> [String: Any]? {
        guard let error = error else {
            return nil
        }
        let nsError = error as NSError
        return [
            "code": nsError.code,
            "message": nsError.localizedDescription
        ]
    }

    public func jsonObject(_ value: Any) -> Any {
        if let dictionary = value as? [AnyHashable: Any] {
            var normalized: [String: Any] = [:]
            for (key, item) in dictionary {
                normalized[String(describing: key)] = jsonObject(item)
            }
            return normalized
        }
        if let array = value as? [Any] {
            return array.map { jsonObject($0) }
        }
        if value is NSNull || value is String || value is NSNumber {
            return value
        }
        return String(describing: value)
    }
}
