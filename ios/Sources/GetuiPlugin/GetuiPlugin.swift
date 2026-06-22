import Foundation
import Capacitor
import GTSDK
import UIKit
import UserNotifications

@objc(GetuiPlugin)
public class GetuiPlugin: CAPPlugin, CAPBridgedPlugin, GeTuiSdkDelegate {
    public let identifier = "GetuiPlugin"
    public let jsName = "Getui"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "initialize", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getClientId", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getVersion", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getStatus", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPushEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "bindAlias", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "unbindAlias", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setTags", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "queryTags", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setSilentTime", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBadge", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "resetBadge", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "runBackgroundEnable", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setChannelId", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "sendFeedbackMessage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "sendMessage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "handleApplinkFeedback", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "checkPermissions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "requestPermissions", returnType: CAPPluginReturnPromise)
    ]

    private let implementation = Getui()

    @objc func initialize(_ call: CAPPluginCall) {
        guard let appId = call.getString("appId"), !appId.isEmpty else {
            call.reject("appId is required on iOS")
            return
        }
        guard let appKey = call.getString("appKey"), !appKey.isEmpty else {
            call.reject("appKey is required on iOS")
            return
        }
        guard let appSecret = call.getString("appSecret"), !appSecret.isEmpty else {
            call.reject("appSecret is required on iOS")
            return
        }

        if let channelId = call.getString("channelId") {
            GeTuiSdk.setChannelId(channelId)
        }
        if call.getBool("runBackground") ?? false {
            GeTuiSdk.runBackgroundEnable(true)
        }

        GeTuiSdk.start(withAppId: appId, appKey: appKey, appSecret: appSecret, delegate: self)

        if call.getBool("requestNotificationPermission") ?? true {
            GeTuiSdk.registerRemoteNotification(notificationOptions(from: call))
        }

        call.resolve(implementation.state())
    }

    @objc func getClientId(_ call: CAPPluginCall) {
        let clientId = GeTuiSdk.clientId()
        if clientId.isEmpty {
            call.resolve([:])
        } else {
            call.resolve(["clientId": clientId])
        }
    }

    @objc func getVersion(_ call: CAPPluginCall) {
        call.resolve(["version": GeTuiSdk.version()])
    }

    @objc func getStatus(_ call: CAPPluginCall) {
        let status = GeTuiSdk.status()
        call.resolve([
            "status": implementation.statusName(status),
            "rawStatus": Int(status.rawValue)
        ])
    }

    @objc func setPushEnabled(_ call: CAPPluginCall) {
        guard let enabled = call.getBool("enabled") else {
            call.reject("enabled is required")
            return
        }
        GeTuiSdk.setPushModeForOff(!enabled)
        call.resolve()
    }

    @objc func bindAlias(_ call: CAPPluginCall) {
        guard let alias = call.getString("alias"), !alias.isEmpty else {
            call.reject("alias is required")
            return
        }
        let sequenceNum = call.getString("sequenceNum") ?? "\(alias)-\(Int(Date().timeIntervalSince1970))"
        GeTuiSdk.bindAlias(alias, andSequenceNum: sequenceNum)
        call.resolve()
    }

    @objc func unbindAlias(_ call: CAPPluginCall) {
        guard let alias = call.getString("alias"), !alias.isEmpty else {
            call.reject("alias is required")
            return
        }
        let sequenceNum = call.getString("sequenceNum") ?? "\(alias)-\(Int(Date().timeIntervalSince1970))"
        let isSelf = call.getBool("isSelf") ?? true
        GeTuiSdk.unbindAlias(alias, andSequenceNum: sequenceNum, andIsSelf: isSelf)
        call.resolve()
    }

    @objc func setTags(_ call: CAPPluginCall) {
        let tags = call.getArray("tags", String.self) ?? []
        let sequenceNum = call.getString("sequenceNum") ?? "\(Int(Date().timeIntervalSince1970))"
        let accepted = GeTuiSdk.setTags(tags, andSequenceNum: sequenceNum)
        call.resolve(["accepted": accepted])
    }

    @objc func queryTags(_ call: CAPPluginCall) {
        let sequenceNum = call.getString("sequenceNum") ?? "\(Int(Date().timeIntervalSince1970))"
        let accepted = GeTuiSdk.queryTag(sequenceNum)
        call.resolve(["accepted": accepted])
    }

    @objc func setSilentTime(_ call: CAPPluginCall) {
        call.unimplemented("setSilentTime is only implemented on Android.")
    }

    @objc func setBadge(_ call: CAPPluginCall) {
        guard let value = call.getInt("badge") else {
            call.reject("badge is required")
            return
        }
        let badge = max(0, value)
        GeTuiSdk.setBadge(UInt(badge))
        updateApplicationBadge(badge) { error in
            if let error = error {
                call.reject(error.localizedDescription, nil, error)
                return
            }
            call.resolve()
        }
    }

    @objc func resetBadge(_ call: CAPPluginCall) {
        GeTuiSdk.resetBadge()
        updateApplicationBadge(0) { error in
            if let error = error {
                call.reject(error.localizedDescription, nil, error)
                return
            }
            call.resolve()
        }
    }

    @objc func runBackgroundEnable(_ call: CAPPluginCall) {
        guard let enabled = call.getBool("enabled") else {
            call.reject("enabled is required")
            return
        }
        GeTuiSdk.runBackgroundEnable(enabled)
        call.resolve()
    }

    @objc func setChannelId(_ call: CAPPluginCall) {
        guard let channelId = call.getString("channelId") else {
            call.reject("channelId is required")
            return
        }
        GeTuiSdk.setChannelId(channelId)
        call.resolve()
    }

    @objc func sendFeedbackMessage(_ call: CAPPluginCall) {
        guard let taskId = call.getString("taskId"), !taskId.isEmpty else {
            call.reject("taskId is required")
            return
        }
        guard let messageId = call.getString("messageId"), !messageId.isEmpty else {
            call.reject("messageId is required")
            return
        }
        guard let actionId = call.getInt("actionId") else {
            call.reject("actionId is required")
            return
        }
        let accepted = GeTuiSdk.sendFeedbackMessage(actionId, andTaskId: taskId, andMsgId: messageId)
        call.resolve(["accepted": accepted])
    }

    @objc func sendMessage(_ call: CAPPluginCall) {
        guard let message = call.getString("message"), let data = message.data(using: .utf8) else {
            call.reject("message is required")
            return
        }
        do {
            let messageId = try GeTuiSdk.sendMessage(data)
            call.resolve(["messageId": messageId])
        } catch {
            call.reject(error.localizedDescription, nil, error)
        }
    }

    @objc func handleApplinkFeedback(_ call: CAPPluginCall) {
        guard let urlString = call.getString("url"), let url = URL(string: urlString) else {
            call.reject("A valid url is required")
            return
        }
        let payload = GeTuiSdk.handleApplinkFeedback(url)
        if let payload = payload, !payload.isEmpty {
            call.resolve(["payload": payload])
        } else {
            call.resolve([:])
        }
    }

    @objc override public func checkPermissions(_ call: CAPPluginCall) {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            call.resolve(["notifications": self.permissionState(settings.authorizationStatus)])
        }
    }

    @objc override public func requestPermissions(_ call: CAPPluginCall) {
        UNUserNotificationCenter.current().requestAuthorization(options: notificationOptions(from: call)) { _, _ in
            DispatchQueue.main.async {
                UIApplication.shared.registerForRemoteNotifications()
                self.checkPermissions(call)
            }
        }
    }

    public func geTuiSdkDidRegisterClient(_ clientId: String) {
        emit("clientId", ["clientId": clientId])
    }

    public func geTuiSDkDidNotifySdkState(_ status: SdkStatus) {
        emit("sdkState", [
            "status": implementation.statusName(status),
            "rawStatus": Int(status.rawValue)
        ])
    }

    public func geTuiSdkDidOccurError(_ error: Error) {
        emit("error", implementation.errorPayload(error) ?? [:])
    }

    public func getuiSdkGrantAuthorization(_ granted: Bool, error: Error?) {
        var data: [String: Any] = ["granted": granted]
        if let errorPayload = implementation.errorPayload(error) {
            data["error"] = errorPayload
        }
        emit("authorization", data)
    }

    @available(iOS 10.0, *)
    public func geTuiSdkNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        emit("notificationArrived", [
            "userInfo": implementation.jsonObject(notification.request.content.userInfo)
        ])
        completionHandler([.badge, .sound, .banner, .list])
    }

    @available(iOS 10.0, *)
    public func geTuiSdkDidReceiveNotification(_ userInfo: [AnyHashable: Any], notificationCenter center: UNUserNotificationCenter?, response: UNNotificationResponse?, fetchCompletionHandler completionHandler: ((UIBackgroundFetchResult) -> Void)? = nil) {
        emit("notificationClicked", [
            "userInfo": implementation.jsonObject(userInfo)
        ])
        completionHandler?(.noData)
    }

    public func geTuiSdkDidReceiveSlience(_ userInfo: [AnyHashable: Any], fromGetui: Bool, offLine: Bool, appId: String?, taskId: String?, msgId: String?, fetchCompletionHandler completionHandler: ((UIBackgroundFetchResult) -> Void)? = nil) {
        var data: [String: Any] = [
            "fromGetui": fromGetui,
            "offline": offLine,
            "userInfo": implementation.jsonObject(userInfo)
        ]
        data["appId"] = appId
        data["taskId"] = taskId
        data["messageId"] = msgId
        if let payload = userInfo["payload"] {
            data["payload"] = implementation.jsonObject(payload)
        }
        emit("transmissionMessage", data)
        completionHandler?(.noData)
    }

    public func geTuiSdkDidSendMessage(_ messageId: String, result isSuccess: Bool, error: Error?) {
        var data: [String: Any] = [
            "action": "sendMessage",
            "sequenceNum": messageId,
            "success": isSuccess
        ]
        if let errorPayload = implementation.errorPayload(error) {
            data["error"] = errorPayload
        }
        emit("commandResult", data)
    }

    public func geTuiSdkDidSendMessage(_ messageId: String, result: Int32) {
        emit("commandResult", [
            "action": "sendMessage",
            "sequenceNum": messageId,
            "success": result == 1
        ])
    }

    public func geTuiSdkDidSetPushMode(_ isModeOff: Bool, error: Error?) {
        var data: [String: Any] = ["enabled": !isModeOff]
        if let errorPayload = implementation.errorPayload(error) {
            data["error"] = errorPayload
        }
        emit("pushMode", data)
    }

    public func geTuiSdkDidAliasAction(_ action: String, result isSuccess: Bool, sequenceNum: String, error: Error?) {
        var data: [String: Any] = [
            "action": action,
            "sequenceNum": sequenceNum,
            "success": isSuccess
        ]
        if let errorPayload = implementation.errorPayload(error) {
            data["error"] = errorPayload
        }
        emit("commandResult", data)
    }

    public func geTuiSdkDidSetTagsAction(_ sequenceNum: String, result isSuccess: Bool, error: Error?) {
        var data: [String: Any] = [
            "action": "setTags",
            "sequenceNum": sequenceNum,
            "success": isSuccess
        ]
        if let errorPayload = implementation.errorPayload(error) {
            data["error"] = errorPayload
        }
        emit("commandResult", data)
    }

    public func getuiSdkDidQueryTag(_ tags: [Any], sequenceNum: String, error: Error?) {
        var data: [String: Any] = [
            "action": "queryTags",
            "sequenceNum": sequenceNum,
            "tags": tags.compactMap { $0 as? String }
        ]
        if let errorPayload = implementation.errorPayload(error) {
            data["error"] = errorPayload
        }
        emit("commandResult", data)
    }

    public func geTuiSdkPopupDidShow(_ info: [AnyHashable: Any]) {
        emit("notificationArrived", [
            "userInfo": implementation.jsonObject(info)
        ])
    }

    public func geTuiSdkPopupDidClick(_ info: [AnyHashable: Any]) {
        emit("notificationClicked", [
            "userInfo": implementation.jsonObject(info)
        ])
    }

    private func emit(_ eventName: String, _ data: [String: Any]) {
        notifyListeners(eventName, data: data, retainUntilConsumed: true)
    }

    private func notificationOptions(from call: CAPPluginCall) -> UNAuthorizationOptions {
        let requested = call.getArray("notificationTypes", String.self) ?? []
        let names = requested.isEmpty ? ["alert", "badge", "sound"] : requested
        var options: UNAuthorizationOptions = []

        for name in names {
            switch name {
            case "alert":
                options.insert(.alert)
            case "badge":
                options.insert(.badge)
            case "sound":
                options.insert(.sound)
            case "carPlay":
                options.insert(.carPlay)
            case "criticalAlert":
                options.insert(.criticalAlert)
            case "providesAppNotificationSettings":
                options.insert(.providesAppNotificationSettings)
            case "provisional":
                options.insert(.provisional)
            default:
                break
            }
        }

        return options
    }

    private func permissionState(_ status: UNAuthorizationStatus) -> String {
        switch status {
        case .notDetermined:
            return "prompt"
        case .denied:
            return "denied"
        case .authorized, .provisional, .ephemeral:
            return "granted"
        @unknown default:
            return "prompt"
        }
    }

    private func updateApplicationBadge(_ badge: Int, completion: @escaping (Error?) -> Void) {
        DispatchQueue.main.async {
            if #available(iOS 16.0, *) {
                UNUserNotificationCenter.current().setBadgeCount(badge, withCompletionHandler: completion)
            } else {
                UIApplication.shared.applicationIconBadgeNumber = badge
                completion(nil)
            }
        }
    }
}
