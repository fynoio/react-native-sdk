import Foundation
import React
import fyno_push_ios
 
@objc(FynoReactNative)
class FynoReactNative: RCTEventEmitter {
    // Event state is only touched on the main thread.
    private var hasListeners = false
    /// Events that arrived before JS subscribed (e.g. the app was launched by tapping a notification).
    private var pendingEvents: [(name: String, body: Any?)] = []
    private static let maxPendingEvents = 20

    override init() {
        super.init()

        let notificationNames: [NSNotification.Name] = [
            .init("onNotificationReceived"),
            .init("onNotificationClicked"),
            .init("onNotificationDismissed"),
        ]

        for name in notificationNames {
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(handleNotificationEvent),
                name: name,
                object: nil
            )
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    let fynosdk = fyno.app

    @objc func handleNotificationEvent(notification: Notification) {
        let name = notification.name.rawValue
        let body = notification.object
        DispatchQueue.main.async {
            if self.hasListeners {
                self.sendEvent(withName: name, body: body)
            } else {
                self.pendingEvents.append((name, body))
                if self.pendingEvents.count > Self.maxPendingEvents {
                    self.pendingEvents.removeFirst()
                }
            }
        }
    }

    open override func supportedEvents() -> [String] {
        return [
            "onNotificationReceived",
            "onNotificationClicked",
            "onNotificationDismissed",
        ]
    }

    // Called by React Native when the first JS listener is added / the last one is removed.
    override func startObserving() {
        DispatchQueue.main.async {
            self.hasListeners = true
            let queued = self.pendingEvents
            self.pendingEvents.removeAll()
            queued.forEach { self.sendEvent(withName: $0.name, body: $0.body) }
        }
    }

    override func stopObserving() {
        DispatchQueue.main.async {
            self.hasListeners = false
        }
    }
    
    @objc
    func initialise(
        _ workspaceId: String,
        integrationID: String,
        distinctID: String,
        version: String,
        baseUrl: String?,
        callbackBaseUrl: String?
    ) {
        fynosdk.initializeApp(workspaceID: workspaceId, integrationID: integrationID, distinctId: distinctID, version: version, baseURL: baseUrl, callbackBaseURL: callbackBaseUrl){
            initResult in
            switch initResult {
            case .success(_):
                print("Initialization successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func registerPush(
        _ provider: String
    ) {
        let isAPNs = String.lowercased(provider)() == "apns" ? true : false
        fynosdk.registerPush(isAPNs: isAPNs) {
            registerPushResult in
            switch registerPushResult {
            case .success(_):
                print("Register Push successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func registerInapp(
        _ integrationID: String
        ) {
        fynosdk.registerInapp(integrationID: integrationID){
            registerInappResult in
            switch registerInappResult {
            case .success(_):
                print("registerInapp successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func mergeProfile(
        _ oldDistinctID: String,
        newDistinctID: String
    ){
        fynosdk.mergeProfile(oldDistinctId:oldDistinctID, newDistinctId: newDistinctID){
            mergeProfileResult in
            switch mergeProfileResult {
            case .success(_):
                print("Merge profile successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func identify(
        _ distinctID: String,
        userName: String
    ){
        fynosdk.identify(newDistinctId: distinctID, userName: userName){
            identifyResult in
            switch identifyResult {
            case .success(_):
                print("Identify User successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }

    @objc
    func updateName(
        _ userName: String
    ) {
        fynosdk.updateName(userName: userName) {
            updateNameResult in
            switch updateNameResult {
            case .success(_):
                print("Update name successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func updateStatus(
        _ callBackUrl:String,
        status: String
    ){
        fynosdk.updateStatus(callbackUrl: callBackUrl, status: status){
            updateStatusResult in
            switch updateStatusResult {
            case .success(_):
                print("Update status successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func resetUser(){
        fynosdk.resetUser() {
            resetUserResult in
            switch resetUserResult {
            case .success(_):
                print("Reset user successful")
                return
            case .failure(let error):
                print(error)
                return
            }
        }
    }
    
    @objc
    func getNotificationToken(_ resolve: @escaping RCTPromiseResolveBlock, rejecter reject: @escaping RCTPromiseRejectBlock) {
        let token = fynosdk.getPushNotificationToken()
        if token.isEmpty {
            reject("GET_PUSH_NOTIFICATION_FAILED", "NO PUSH TOKEN FOUND", nil)
            return
        }
        resolve(token)
    }
    
    @objc
    override static func requiresMainQueueSetup() -> Bool {
        return true
    }
}
