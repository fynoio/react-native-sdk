#import "React/RCTBridgeModule.h"
#import "React/RCTEventEmitter.h"

@interface RCT_EXTERN_MODULE(FynoReactNative, RCTEventEmitter)

RCT_EXTERN_METHOD(initialise:(NSString *)workspaceId
                  integrationID:(NSString *)integrationID
                  distinctID:(NSString *)distinctID
                  version:(NSString *)version
                  baseUrl:(NSString *)baseUrl
                  callbackBaseUrl:(NSString *)callbackBaseUrl)

RCT_EXTERN_METHOD(registerPush:(NSString *)provider)

RCT_EXTERN_METHOD(registerInapp:(NSString *)integrationID)

RCT_EXTERN_METHOD(mergeProfile:(NSString *)oldDistinctID
                  newDistinctID:(NSString *)newDistinctID)

RCT_EXTERN_METHOD(identify:(NSString *)distinctID
                  userName:(NSString *)userName)

RCT_EXTERN_METHOD(updateName:(NSString *)userName)

RCT_EXTERN_METHOD(updateStatus:(NSString *)callBackUrl
                  status:(NSString *)status)

RCT_EXTERN_METHOD(resetUser)

RCT_EXTERN_METHOD(getNotificationToken:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject)

@end
