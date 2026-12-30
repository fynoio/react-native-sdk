import { NativeModules, Platform } from "react-native";

const { FynoReactNative } = NativeModules;

function initialise(
  workspaceId,
  integrationID,
  userId,
  version,
  baseUrl,
  callbackBaseUrl
) {
  return new Promise((resolve, reject) => {
    try {
      const user = Platform.OS === "android" && userId === "" ? null : userId;
      FynoReactNative.initialise(
        workspaceId,
        integrationID,
        user,
        version || "live",
        baseUrl || null,
        callbackBaseUrl || null
      );
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function registerPush(provider) {
  // Accept the pre-6.0 call registerPush(xiaomiAppId, xiaomiAppKey, pushRegion, provider):
  // Xiaomi support was removed, so only the last argument (provider) is used.
  if (arguments.length > 1) {
    console.warn(
      "[Fyno] registerPush(xiaomiApplicationId, xiaomiApplicationKey, pushRegion, provider) is deprecated. Xiaomi is no longer supported; call registerPush(provider)."
    );
    provider = arguments[arguments.length - 1];
  }
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.registerPush(provider);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function identifyUser(uniqueID, userName) {
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.identify(uniqueID, userName);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function registerInapp(integrationID) {
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.registerInapp(integrationID);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function mergeProfile(oldDistinctId, newDistinctId) {
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.mergeProfile(oldDistinctId, newDistinctId);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function updateStatus(callBackUrl, status) {
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.updateStatus(callBackUrl, status);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function resetUser() {
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.resetUser();
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function updateName(userName) {
  return new Promise((resolve, reject) => {
    try {
      FynoReactNative.updateName(userName);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function isFynoNotification(remoteMessage) {
  return new Promise((resolve, reject) => {
    try {
      if (Platform.OS !== "android") {
        throw new Error("isFynoNotification is only supported on Android");
      }

      resolve(FynoReactNative.isFynoNotification(remoteMessage));
    } catch (err) {
      reject(err);
    }
  });
}

function handleFynoNotification(remoteMessage) {
  return new Promise((resolve, reject) => {
    try {
      if (Platform.OS !== "android") {
        throw new Error("handleFynoNotification is only supported on Android");
      }

      FynoReactNative.handleFynoNotification(remoteMessage);
      resolve();
    } catch (err) {
      reject(err);
    }
  });
}

function getNotificationToken() {
  return new Promise(async (resolve, reject) => {
    try {
      const pushToken = await FynoReactNative.getNotificationToken();
      resolve(pushToken);
    } catch (err) {
      reject(err);
    }
  });
}

const FynoRN = {
  initialise,
  registerPush,
  identifyUser,
  mergeProfile,
  updateStatus,
  resetUser,
  registerInapp,
  updateName,
  isFynoNotification,
  handleFynoNotification,
  getNotificationToken,
};

export default FynoRN;

export {
  initialise,
  registerPush,
  identifyUser,
  mergeProfile,
  updateStatus,
  resetUser,
  registerInapp,
  updateName,
  isFynoNotification,
  handleFynoNotification,
  getNotificationToken,
};
