import type { PermissionState, PluginListenerHandle } from '@capacitor/core';

export type GetuiStatus = 'starting' | 'started' | 'stopped' | 'offline' | 'unknown';

export interface GetuiPermissionStatus {
  notifications: PermissionState;
}

export interface InitializeOptions {
  /**
   * Required on iOS. Android reads the App ID from the GETUI_APPID manifest placeholder.
   */
  appId?: string;
  /**
   * Required on iOS.
   */
  appKey?: string;
  /**
   * Required on iOS.
   */
  appSecret?: string;
  /**
   * iOS only. Defaults to true and calls GeTuiSdk.registerRemoteNotification().
   */
  requestNotificationPermission?: boolean;
  /**
   * iOS notification authorization options. Defaults to alert, badge, and sound.
   */
  notificationTypes?: (
    | 'alert'
    | 'badge'
    | 'sound'
    | 'carPlay'
    | 'criticalAlert'
    | 'providesAppNotificationSettings'
    | 'provisional'
  )[];
  /**
   * iOS only. Can also be set with setChannelId().
   */
  channelId?: string;
  /**
   * iOS only. Enables Getui background running before SDK start.
   */
  runBackground?: boolean;
  /**
   * Android only. Enables the Getui debug logger.
   */
  debug?: boolean;
}

export interface GetuiState {
  clientId?: string;
  version: string;
  status?: GetuiStatus;
  rawStatus?: number;
}

export interface ClientIdResult {
  clientId?: string;
}

export interface VersionResult {
  version: string;
}

export interface StatusResult {
  status: GetuiStatus;
  rawStatus?: number;
}

export interface SetPushEnabledOptions {
  enabled: boolean;
}

export interface AliasOptions {
  alias: string;
  sequenceNum?: string;
}

export interface UnbindAliasOptions extends AliasOptions {
  /**
   * Android default is false, iOS default is true.
   */
  isSelf?: boolean;
}

export interface TagOptions {
  tags: string[];
  sequenceNum?: string;
}

export interface SequenceOptions {
  sequenceNum?: string;
}

export interface SilentTimeOptions {
  beginHour: number;
  durationHour: number;
}

export interface BadgeOptions {
  badge: number;
}

export interface FeedbackOptions {
  taskId: string;
  messageId: string;
  actionId: number;
}

export interface SendMessageOptions {
  message: string;
  taskId?: string;
}

export interface SendMessageResult {
  messageId?: string;
}

export interface AcceptedResult {
  accepted: boolean;
}

export interface GetuiErrorInfo {
  code?: number;
  message?: string;
}

export interface ClientIdEvent {
  clientId: string;
}

export interface OnlineStateEvent {
  online: boolean;
}

export interface TransmissionMessageEvent {
  appId?: string;
  taskId?: string;
  messageId?: string;
  packageName?: string;
  clientId?: string;
  payload?: string;
  payloadBase64?: string;
  fromGetui?: boolean;
  offline?: boolean;
  userInfo?: Record<string, unknown>;
}

export interface NotificationEvent {
  appId?: string;
  taskId?: string;
  messageId?: string;
  packageName?: string;
  clientId?: string;
  title?: string;
  content?: string;
  userInfo?: Record<string, unknown>;
}

export interface CommandResultEvent {
  action?: string | number;
  sequenceNum?: string;
  code?: string;
  success?: boolean;
  error?: GetuiErrorInfo;
  tags?: string[];
  raw?: Record<string, unknown>;
}

export interface PushModeEvent {
  enabled: boolean;
  error?: GetuiErrorInfo;
}

export interface AuthorizationEvent {
  granted: boolean;
  error?: GetuiErrorInfo;
}

export interface GetuiPlugin {
  initialize(options?: InitializeOptions): Promise<GetuiState>;
  getClientId(): Promise<ClientIdResult>;
  getVersion(): Promise<VersionResult>;
  getStatus(): Promise<StatusResult>;
  setPushEnabled(options: SetPushEnabledOptions): Promise<void>;
  bindAlias(options: AliasOptions): Promise<void>;
  unbindAlias(options: UnbindAliasOptions): Promise<void>;
  setTags(options: TagOptions): Promise<AcceptedResult>;
  queryTags(options?: SequenceOptions): Promise<AcceptedResult>;
  setSilentTime(options: SilentTimeOptions): Promise<AcceptedResult>;
  setBadge(options: BadgeOptions): Promise<void>;
  resetBadge(): Promise<void>;
  runBackgroundEnable(options: { enabled: boolean }): Promise<void>;
  setChannelId(options: { channelId: string }): Promise<void>;
  sendFeedbackMessage(options: FeedbackOptions): Promise<AcceptedResult>;
  sendMessage(options: SendMessageOptions): Promise<SendMessageResult>;
  handleApplinkFeedback(options: { url: string }): Promise<{ payload?: string }>;
  checkPermissions(): Promise<GetuiPermissionStatus>;
  requestPermissions(options?: {
    notificationTypes?: InitializeOptions['notificationTypes'];
  }): Promise<GetuiPermissionStatus>;
  addListener(eventName: 'clientId', listenerFunc: (event: ClientIdEvent) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'onlineState', listenerFunc: (event: OnlineStateEvent) => void): Promise<PluginListenerHandle>;
  addListener(
    eventName: 'transmissionMessage',
    listenerFunc: (event: TransmissionMessageEvent) => void,
  ): Promise<PluginListenerHandle>;
  addListener(
    eventName: 'notificationArrived',
    listenerFunc: (event: NotificationEvent) => void,
  ): Promise<PluginListenerHandle>;
  addListener(
    eventName: 'notificationClicked',
    listenerFunc: (event: NotificationEvent) => void,
  ): Promise<PluginListenerHandle>;
  addListener(
    eventName: 'commandResult',
    listenerFunc: (event: CommandResultEvent) => void,
  ): Promise<PluginListenerHandle>;
  addListener(eventName: 'pushMode', listenerFunc: (event: PushModeEvent) => void): Promise<PluginListenerHandle>;
  addListener(
    eventName: 'authorization',
    listenerFunc: (event: AuthorizationEvent) => void,
  ): Promise<PluginListenerHandle>;
  addListener(eventName: 'sdkState', listenerFunc: (event: StatusResult) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'error', listenerFunc: (event: GetuiErrorInfo) => void): Promise<PluginListenerHandle>;
  removeAllListeners(): Promise<void>;
}
