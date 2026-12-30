export function initialise(
  workspaceId: string,
  integrationID: string,
  userId: string,
  version?: "live" | "test",
  /** Base URL for profile, event and token calls, including the API version path. iOS default: https://api.fyno.io/v2. On Android set `io.fyno.sdk.BASE_URL` in AndroidManifest.xml instead; this argument is ignored there. */
  baseUrl?: string,
  /** iOS: base URL for delivery callbacks (default: the callback URL received in the notification is used as is). Not supported on Android; ignored there. */
  callbackBaseUrl?: string
): Promise<void>;

/** `provider` is "apns" or "fcm" on iOS. Android supports FCM only. */
export function registerPush(provider: "apns" | "fcm"): Promise<void>;

export function identifyUser(uniqueID: string, userName: string): Promise<void>;

export function registerInapp(integrationID: string): Promise<void>;

export function mergeProfile(
  oldDistinctId: string,
  newDistinctId: string
): Promise<void>;

export function updateStatus(
  callBackUrl: string,
  status: string
): Promise<void>;

export function resetUser(): Promise<void>;

export function updateName(userName: string): Promise<void>;

export function isFynoNotification(remoteMessage: any): Promise<boolean>;

export function handleFynoNotification(remoteMessage: any): Promise<void>;

export function getNotificationToken(): Promise<string>;

declare const FynoRN: {
  initialise: typeof initialise;
  registerPush: typeof registerPush;
  identifyUser: typeof identifyUser;
  mergeProfile: typeof mergeProfile;
  updateStatus: typeof updateStatus;
  resetUser: typeof resetUser;
  registerInapp: typeof registerInapp;
  updateName: typeof updateName;
  isFynoNotification: typeof isFynoNotification;
  handleFynoNotification: typeof handleFynoNotification;
  getNotificationToken: typeof getNotificationToken;
};

export default FynoRN;
