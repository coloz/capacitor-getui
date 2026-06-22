# capacitor-getui

Capacitor plugin for Getui push SDK.

## Install

```bash
npm install capacitor-getui
npx cap sync
```

## Android

Set the Getui App ID in your app module Gradle config. The SDK reads it from the merged Android manifest.

```groovy
android {
    defaultConfig {
        manifestPlaceholders += [
            GETUI_APPID: "your_getui_app_id"
        ]
    }
}
```

The plugin includes `com.getui:gtsdk:3.3.13.0` and `com.getui:gtc:3.3.1.0`, plus the Getui Maven repository. You can override them from the root Gradle project:

```groovy
ext {
    getuiGtsdkVersion = "3.3.13.0"
    getuiGtcVersion = "3.3.1.0"
}
```

On Android 13+, request the notification permission before expecting notification display:

```ts
await Getui.requestPermissions();
```

## iOS

The plugin links the no-IDFA Getui SDK xcframeworks from `.source/GETUI_IOS_SDK_3.1.0.0/Lib/GtSdkLib-noidfa` through `ios/Frameworks`.

Enable Push Notifications and Background Modes in Xcode as required by your app. Initialize with the iOS credentials from Getui:

```ts
await Getui.initialize({
  appId: 'your_ios_app_id',
  appKey: 'your_ios_app_key',
  appSecret: 'your_ios_app_secret',
});
```

## Usage

```ts
import { Getui } from 'capacitor-getui';

await Getui.addListener('clientId', ({ clientId }) => {
  console.log('Getui CID', clientId);
});

await Getui.addListener('transmissionMessage', message => {
  console.log('Getui payload', message.payload, message);
});

await Getui.initialize({
  appId: 'ios_app_id',
  appKey: 'ios_app_key',
  appSecret: 'ios_app_secret',
  debug: true,
});

const { clientId } = await Getui.getClientId();
await Getui.bindAlias({ alias: 'user-123' });
await Getui.setTags({ tags: ['paid', 'beta'] });
```

## Platform notes

- `setSilentTime` is Android only.
- `setBadge`, `resetBadge`, `runBackgroundEnable`, `setChannelId`, `sendMessage`, `queryTags`, and `handleApplinkFeedback` are iOS only.
- Android `initialize()` does not accept App ID dynamically because Getui reads `GETUI_APPID` from the manifest.

## API

<docgen-index>

* [`initialize(...)`](#initialize)
* [`getClientId()`](#getclientid)
* [`getVersion()`](#getversion)
* [`getStatus()`](#getstatus)
* [`setPushEnabled(...)`](#setpushenabled)
* [`bindAlias(...)`](#bindalias)
* [`unbindAlias(...)`](#unbindalias)
* [`setTags(...)`](#settags)
* [`queryTags(...)`](#querytags)
* [`setSilentTime(...)`](#setsilenttime)
* [`setBadge(...)`](#setbadge)
* [`resetBadge()`](#resetbadge)
* [`runBackgroundEnable(...)`](#runbackgroundenable)
* [`setChannelId(...)`](#setchannelid)
* [`sendFeedbackMessage(...)`](#sendfeedbackmessage)
* [`sendMessage(...)`](#sendmessage)
* [`handleApplinkFeedback(...)`](#handleapplinkfeedback)
* [`checkPermissions()`](#checkpermissions)
* [`requestPermissions(...)`](#requestpermissions)
* [`addListener('clientId', ...)`](#addlistenerclientid-)
* [`addListener('onlineState', ...)`](#addlisteneronlinestate-)
* [`addListener('transmissionMessage', ...)`](#addlistenertransmissionmessage-)
* [`addListener('notificationArrived', ...)`](#addlistenernotificationarrived-)
* [`addListener('notificationClicked', ...)`](#addlistenernotificationclicked-)
* [`addListener('commandResult', ...)`](#addlistenercommandresult-)
* [`addListener('pushMode', ...)`](#addlistenerpushmode-)
* [`addListener('authorization', ...)`](#addlistenerauthorization-)
* [`addListener('sdkState', ...)`](#addlistenersdkstate-)
* [`addListener('error', ...)`](#addlistenererror-)
* [`removeAllListeners()`](#removealllisteners)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### initialize(...)

```typescript
initialize(options?: InitializeOptions | undefined) => Promise<GetuiState>
```

| Param         | Type                                                            |
| ------------- | --------------------------------------------------------------- |
| **`options`** | <code><a href="#initializeoptions">InitializeOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#getuistate">GetuiState</a>&gt;</code>

--------------------


### getClientId()

```typescript
getClientId() => Promise<ClientIdResult>
```

**Returns:** <code>Promise&lt;<a href="#clientidresult">ClientIdResult</a>&gt;</code>

--------------------


### getVersion()

```typescript
getVersion() => Promise<VersionResult>
```

**Returns:** <code>Promise&lt;<a href="#versionresult">VersionResult</a>&gt;</code>

--------------------


### getStatus()

```typescript
getStatus() => Promise<StatusResult>
```

**Returns:** <code>Promise&lt;<a href="#statusresult">StatusResult</a>&gt;</code>

--------------------


### setPushEnabled(...)

```typescript
setPushEnabled(options: SetPushEnabledOptions) => Promise<void>
```

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#setpushenabledoptions">SetPushEnabledOptions</a></code> |

--------------------


### bindAlias(...)

```typescript
bindAlias(options: AliasOptions) => Promise<void>
```

| Param         | Type                                                  |
| ------------- | ----------------------------------------------------- |
| **`options`** | <code><a href="#aliasoptions">AliasOptions</a></code> |

--------------------


### unbindAlias(...)

```typescript
unbindAlias(options: UnbindAliasOptions) => Promise<void>
```

| Param         | Type                                                              |
| ------------- | ----------------------------------------------------------------- |
| **`options`** | <code><a href="#unbindaliasoptions">UnbindAliasOptions</a></code> |

--------------------


### setTags(...)

```typescript
setTags(options: TagOptions) => Promise<AcceptedResult>
```

| Param         | Type                                              |
| ------------- | ------------------------------------------------- |
| **`options`** | <code><a href="#tagoptions">TagOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#acceptedresult">AcceptedResult</a>&gt;</code>

--------------------


### queryTags(...)

```typescript
queryTags(options?: SequenceOptions | undefined) => Promise<AcceptedResult>
```

| Param         | Type                                                        |
| ------------- | ----------------------------------------------------------- |
| **`options`** | <code><a href="#sequenceoptions">SequenceOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#acceptedresult">AcceptedResult</a>&gt;</code>

--------------------


### setSilentTime(...)

```typescript
setSilentTime(options: SilentTimeOptions) => Promise<AcceptedResult>
```

| Param         | Type                                                            |
| ------------- | --------------------------------------------------------------- |
| **`options`** | <code><a href="#silenttimeoptions">SilentTimeOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#acceptedresult">AcceptedResult</a>&gt;</code>

--------------------


### setBadge(...)

```typescript
setBadge(options: BadgeOptions) => Promise<void>
```

| Param         | Type                                                  |
| ------------- | ----------------------------------------------------- |
| **`options`** | <code><a href="#badgeoptions">BadgeOptions</a></code> |

--------------------


### resetBadge()

```typescript
resetBadge() => Promise<void>
```

--------------------


### runBackgroundEnable(...)

```typescript
runBackgroundEnable(options: { enabled: boolean; }) => Promise<void>
```

| Param         | Type                               |
| ------------- | ---------------------------------- |
| **`options`** | <code>{ enabled: boolean; }</code> |

--------------------


### setChannelId(...)

```typescript
setChannelId(options: { channelId: string; }) => Promise<void>
```

| Param         | Type                                |
| ------------- | ----------------------------------- |
| **`options`** | <code>{ channelId: string; }</code> |

--------------------


### sendFeedbackMessage(...)

```typescript
sendFeedbackMessage(options: FeedbackOptions) => Promise<AcceptedResult>
```

| Param         | Type                                                        |
| ------------- | ----------------------------------------------------------- |
| **`options`** | <code><a href="#feedbackoptions">FeedbackOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#acceptedresult">AcceptedResult</a>&gt;</code>

--------------------


### sendMessage(...)

```typescript
sendMessage(options: SendMessageOptions) => Promise<SendMessageResult>
```

| Param         | Type                                                              |
| ------------- | ----------------------------------------------------------------- |
| **`options`** | <code><a href="#sendmessageoptions">SendMessageOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#sendmessageresult">SendMessageResult</a>&gt;</code>

--------------------


### handleApplinkFeedback(...)

```typescript
handleApplinkFeedback(options: { url: string; }) => Promise<{ payload?: string; }>
```

| Param         | Type                          |
| ------------- | ----------------------------- |
| **`options`** | <code>{ url: string; }</code> |

**Returns:** <code>Promise&lt;{ payload?: string; }&gt;</code>

--------------------


### checkPermissions()

```typescript
checkPermissions() => Promise<GetuiPermissionStatus>
```

**Returns:** <code>Promise&lt;<a href="#getuipermissionstatus">GetuiPermissionStatus</a>&gt;</code>

--------------------


### requestPermissions(...)

```typescript
requestPermissions(options?: { notificationTypes?: InitializeOptions['notificationTypes']; } | undefined) => Promise<GetuiPermissionStatus>
```

| Param         | Type                                                                                                                                                          |
| ------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **`options`** | <code>{ notificationTypes?: ('alert' \| 'badge' \| 'sound' \| 'carPlay' \| 'criticalAlert' \| 'providesAppNotificationSettings' \| 'provisional')[]; }</code> |

**Returns:** <code>Promise&lt;<a href="#getuipermissionstatus">GetuiPermissionStatus</a>&gt;</code>

--------------------


### addListener('clientId', ...)

```typescript
addListener(eventName: 'clientId', listenerFunc: (event: ClientIdEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                        |
| ------------------ | --------------------------------------------------------------------------- |
| **`eventName`**    | <code>'clientId'</code>                                                     |
| **`listenerFunc`** | <code>(event: <a href="#clientidevent">ClientIdEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('onlineState', ...)

```typescript
addListener(eventName: 'onlineState', listenerFunc: (event: OnlineStateEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                              |
| ------------------ | --------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'onlineState'</code>                                                        |
| **`listenerFunc`** | <code>(event: <a href="#onlinestateevent">OnlineStateEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('transmissionMessage', ...)

```typescript
addListener(eventName: 'transmissionMessage', listenerFunc: (event: TransmissionMessageEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                              |
| ------------------ | ------------------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'transmissionMessage'</code>                                                                |
| **`listenerFunc`** | <code>(event: <a href="#transmissionmessageevent">TransmissionMessageEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('notificationArrived', ...)

```typescript
addListener(eventName: 'notificationArrived', listenerFunc: (event: NotificationEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                |
| ------------------ | ----------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'notificationArrived'</code>                                                  |
| **`listenerFunc`** | <code>(event: <a href="#notificationevent">NotificationEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('notificationClicked', ...)

```typescript
addListener(eventName: 'notificationClicked', listenerFunc: (event: NotificationEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                |
| ------------------ | ----------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'notificationClicked'</code>                                                  |
| **`listenerFunc`** | <code>(event: <a href="#notificationevent">NotificationEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('commandResult', ...)

```typescript
addListener(eventName: 'commandResult', listenerFunc: (event: CommandResultEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                  |
| ------------------ | ------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'commandResult'</code>                                                          |
| **`listenerFunc`** | <code>(event: <a href="#commandresultevent">CommandResultEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('pushMode', ...)

```typescript
addListener(eventName: 'pushMode', listenerFunc: (event: PushModeEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                        |
| ------------------ | --------------------------------------------------------------------------- |
| **`eventName`**    | <code>'pushMode'</code>                                                     |
| **`listenerFunc`** | <code>(event: <a href="#pushmodeevent">PushModeEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('authorization', ...)

```typescript
addListener(eventName: 'authorization', listenerFunc: (event: AuthorizationEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                  |
| ------------------ | ------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'authorization'</code>                                                          |
| **`listenerFunc`** | <code>(event: <a href="#authorizationevent">AuthorizationEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('sdkState', ...)

```typescript
addListener(eventName: 'sdkState', listenerFunc: (event: StatusResult) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                      |
| ------------------ | ------------------------------------------------------------------------- |
| **`eventName`**    | <code>'sdkState'</code>                                                   |
| **`listenerFunc`** | <code>(event: <a href="#statusresult">StatusResult</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('error', ...)

```typescript
addListener(eventName: 'error', listenerFunc: (event: GetuiErrorInfo) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                          |
| ------------------ | ----------------------------------------------------------------------------- |
| **`eventName`**    | <code>'error'</code>                                                          |
| **`listenerFunc`** | <code>(event: <a href="#getuierrorinfo">GetuiErrorInfo</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### removeAllListeners()

```typescript
removeAllListeners() => Promise<void>
```

--------------------


### Interfaces


#### GetuiState

| Prop            | Type                                                |
| --------------- | --------------------------------------------------- |
| **`clientId`**  | <code>string</code>                                 |
| **`version`**   | <code>string</code>                                 |
| **`status`**    | <code><a href="#getuistatus">GetuiStatus</a></code> |
| **`rawStatus`** | <code>number</code>                                 |


#### InitializeOptions

| Prop                                | Type                                                                                                                                 | Description                                                                          |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------ |
| **`appId`**                         | <code>string</code>                                                                                                                  | Required on iOS. Android reads the App ID from the GETUI_APPID manifest placeholder. |
| **`appKey`**                        | <code>string</code>                                                                                                                  | Required on iOS.                                                                     |
| **`appSecret`**                     | <code>string</code>                                                                                                                  | Required on iOS.                                                                     |
| **`requestNotificationPermission`** | <code>boolean</code>                                                                                                                 | iOS only. Defaults to true and calls GeTuiSdk.registerRemoteNotification().          |
| **`notificationTypes`**             | <code>('alert' \| 'badge' \| 'sound' \| 'carPlay' \| 'criticalAlert' \| 'providesAppNotificationSettings' \| 'provisional')[]</code> | iOS notification authorization options. Defaults to alert, badge, and sound.         |
| **`channelId`**                     | <code>string</code>                                                                                                                  | iOS only. Can also be set with setChannelId().                                       |
| **`runBackground`**                 | <code>boolean</code>                                                                                                                 | iOS only. Enables Getui background running before SDK start.                         |
| **`debug`**                         | <code>boolean</code>                                                                                                                 | Android only. Enables the Getui debug logger.                                        |


#### ClientIdResult

| Prop           | Type                |
| -------------- | ------------------- |
| **`clientId`** | <code>string</code> |


#### VersionResult

| Prop          | Type                |
| ------------- | ------------------- |
| **`version`** | <code>string</code> |


#### StatusResult

| Prop            | Type                                                |
| --------------- | --------------------------------------------------- |
| **`status`**    | <code><a href="#getuistatus">GetuiStatus</a></code> |
| **`rawStatus`** | <code>number</code>                                 |


#### SetPushEnabledOptions

| Prop          | Type                 |
| ------------- | -------------------- |
| **`enabled`** | <code>boolean</code> |


#### AliasOptions

| Prop              | Type                |
| ----------------- | ------------------- |
| **`alias`**       | <code>string</code> |
| **`sequenceNum`** | <code>string</code> |


#### UnbindAliasOptions

| Prop         | Type                 | Description                                    |
| ------------ | -------------------- | ---------------------------------------------- |
| **`isSelf`** | <code>boolean</code> | Android default is false, iOS default is true. |


#### AcceptedResult

| Prop           | Type                 |
| -------------- | -------------------- |
| **`accepted`** | <code>boolean</code> |


#### TagOptions

| Prop              | Type                  |
| ----------------- | --------------------- |
| **`tags`**        | <code>string[]</code> |
| **`sequenceNum`** | <code>string</code>   |


#### SequenceOptions

| Prop              | Type                |
| ----------------- | ------------------- |
| **`sequenceNum`** | <code>string</code> |


#### SilentTimeOptions

| Prop               | Type                |
| ------------------ | ------------------- |
| **`beginHour`**    | <code>number</code> |
| **`durationHour`** | <code>number</code> |


#### BadgeOptions

| Prop        | Type                |
| ----------- | ------------------- |
| **`badge`** | <code>number</code> |


#### FeedbackOptions

| Prop            | Type                |
| --------------- | ------------------- |
| **`taskId`**    | <code>string</code> |
| **`messageId`** | <code>string</code> |
| **`actionId`**  | <code>number</code> |


#### SendMessageResult

| Prop            | Type                |
| --------------- | ------------------- |
| **`messageId`** | <code>string</code> |


#### SendMessageOptions

| Prop          | Type                |
| ------------- | ------------------- |
| **`message`** | <code>string</code> |
| **`taskId`**  | <code>string</code> |


#### GetuiPermissionStatus

| Prop                | Type                                                        |
| ------------------- | ----------------------------------------------------------- |
| **`notifications`** | <code><a href="#permissionstate">PermissionState</a></code> |


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


#### ClientIdEvent

| Prop           | Type                |
| -------------- | ------------------- |
| **`clientId`** | <code>string</code> |


#### OnlineStateEvent

| Prop         | Type                 |
| ------------ | -------------------- |
| **`online`** | <code>boolean</code> |


#### TransmissionMessageEvent

| Prop                | Type                                                             |
| ------------------- | ---------------------------------------------------------------- |
| **`appId`**         | <code>string</code>                                              |
| **`taskId`**        | <code>string</code>                                              |
| **`messageId`**     | <code>string</code>                                              |
| **`packageName`**   | <code>string</code>                                              |
| **`clientId`**      | <code>string</code>                                              |
| **`payload`**       | <code>string</code>                                              |
| **`payloadBase64`** | <code>string</code>                                              |
| **`fromGetui`**     | <code>boolean</code>                                             |
| **`offline`**       | <code>boolean</code>                                             |
| **`userInfo`**      | <code><a href="#record">Record</a>&lt;string, unknown&gt;</code> |


#### NotificationEvent

| Prop              | Type                                                             |
| ----------------- | ---------------------------------------------------------------- |
| **`appId`**       | <code>string</code>                                              |
| **`taskId`**      | <code>string</code>                                              |
| **`messageId`**   | <code>string</code>                                              |
| **`packageName`** | <code>string</code>                                              |
| **`clientId`**    | <code>string</code>                                              |
| **`title`**       | <code>string</code>                                              |
| **`content`**     | <code>string</code>                                              |
| **`userInfo`**    | <code><a href="#record">Record</a>&lt;string, unknown&gt;</code> |


#### CommandResultEvent

| Prop              | Type                                                             |
| ----------------- | ---------------------------------------------------------------- |
| **`action`**      | <code>string \| number</code>                                    |
| **`sequenceNum`** | <code>string</code>                                              |
| **`code`**        | <code>string</code>                                              |
| **`success`**     | <code>boolean</code>                                             |
| **`error`**       | <code><a href="#getuierrorinfo">GetuiErrorInfo</a></code>        |
| **`tags`**        | <code>string[]</code>                                            |
| **`raw`**         | <code><a href="#record">Record</a>&lt;string, unknown&gt;</code> |


#### GetuiErrorInfo

| Prop          | Type                |
| ------------- | ------------------- |
| **`code`**    | <code>number</code> |
| **`message`** | <code>string</code> |


#### PushModeEvent

| Prop          | Type                                                      |
| ------------- | --------------------------------------------------------- |
| **`enabled`** | <code>boolean</code>                                      |
| **`error`**   | <code><a href="#getuierrorinfo">GetuiErrorInfo</a></code> |


#### AuthorizationEvent

| Prop          | Type                                                      |
| ------------- | --------------------------------------------------------- |
| **`granted`** | <code>boolean</code>                                      |
| **`error`**   | <code><a href="#getuierrorinfo">GetuiErrorInfo</a></code> |


### Type Aliases


#### GetuiStatus

<code>'starting' | 'started' | 'stopped' | 'offline' | 'unknown'</code>


#### PermissionState

<code>'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'</code>


#### Record

Construct a type with a set of properties K of type T

<code>{ [P in K]: T; }</code>

</docgen-api>
