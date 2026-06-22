package com.diandeng.capacitor.getui;

import android.content.Context;
import android.util.Base64;
import com.getcapacitor.JSObject;
import com.igexin.sdk.GTIntentService;
import com.igexin.sdk.PushConsts;
import com.igexin.sdk.message.BindAliasCmdMessage;
import com.igexin.sdk.message.FeedbackCmdMessage;
import com.igexin.sdk.message.GTCmdMessage;
import com.igexin.sdk.message.GTNotificationMessage;
import com.igexin.sdk.message.GTTransmitMessage;
import com.igexin.sdk.message.SetTagCmdMessage;
import com.igexin.sdk.message.UnBindAliasCmdMessage;
import java.nio.charset.StandardCharsets;

public class GetuiIntentService extends GTIntentService {

    private static String lastClientId;

    public static String getLastClientId() {
        return lastClientId;
    }

    @Override
    public void onReceiveServicePid(Context context, int pid) {
        JSObject data = new JSObject();
        data.put("pid", pid);
        GetuiPlugin.notifyEvent("servicePid", data);
    }

    @Override
    public void onReceiveClientId(Context context, String clientId) {
        lastClientId = clientId;
        JSObject data = new JSObject();
        data.put("clientId", clientId);
        GetuiPlugin.notifyEvent("clientId", data);
    }

    @Override
    public void onReceiveOnlineState(Context context, boolean online) {
        JSObject data = new JSObject();
        data.put("online", online);
        GetuiPlugin.notifyEvent("onlineState", data);
    }

    @Override
    public void onReceiveMessageData(Context context, GTTransmitMessage message) {
        JSObject data = new JSObject();
        data.put("appId", message.getAppid());
        data.put("taskId", message.getTaskId());
        data.put("messageId", message.getMessageId());
        data.put("packageName", message.getPkgName());
        data.put("clientId", message.getClientId());

        byte[] payload = message.getPayload();
        if (payload != null) {
            data.put("payload", new String(payload, StandardCharsets.UTF_8));
            data.put("payloadBase64", Base64.encodeToString(payload, Base64.NO_WRAP));
        }

        GetuiPlugin.notifyEvent("transmissionMessage", data);
    }

    @Override
    public void onNotificationMessageArrived(Context context, GTNotificationMessage message) {
        GetuiPlugin.notifyEvent("notificationArrived", notificationToJson(message));
    }

    @Override
    public void onNotificationMessageClicked(Context context, GTNotificationMessage message) {
        GetuiPlugin.notifyEvent("notificationClicked", notificationToJson(message));
    }

    @Override
    public void onReceiveCommandResult(Context context, GTCmdMessage commandMessage) {
        JSObject data = new JSObject();
        int action = commandMessage.getAction();
        data.put("action", action);

        if (action == PushConsts.SET_TAG_RESULT && commandMessage instanceof SetTagCmdMessage) {
            SetTagCmdMessage message = (SetTagCmdMessage) commandMessage;
            data.put("sequenceNum", message.getSn());
            data.put("code", message.getCode());
        } else if (action == PushConsts.BIND_ALIAS_RESULT && commandMessage instanceof BindAliasCmdMessage) {
            BindAliasCmdMessage message = (BindAliasCmdMessage) commandMessage;
            data.put("sequenceNum", message.getSn());
            data.put("code", message.getCode());
            data.put("rawAction", "bindAlias");
        } else if (action == PushConsts.UNBIND_ALIAS_RESULT && commandMessage instanceof UnBindAliasCmdMessage) {
            UnBindAliasCmdMessage message = (UnBindAliasCmdMessage) commandMessage;
            data.put("sequenceNum", message.getSn());
            data.put("code", message.getCode());
            data.put("rawAction", "unbindAlias");
        } else if (action == PushConsts.THIRDPART_FEEDBACK && commandMessage instanceof FeedbackCmdMessage) {
            FeedbackCmdMessage message = (FeedbackCmdMessage) commandMessage;
            JSObject raw = new JSObject();
            raw.put("appId", message.getAppid());
            raw.put("taskId", message.getTaskId());
            raw.put("actionId", message.getActionId());
            raw.put("result", message.getResult());
            raw.put("timestamp", message.getTimeStamp());
            raw.put("clientId", message.getClientId());
            data.put("raw", raw);
        }

        GetuiPlugin.notifyEvent("commandResult", data);
    }

    private JSObject notificationToJson(GTNotificationMessage message) {
        JSObject data = new JSObject();
        data.put("appId", message.getAppid());
        data.put("taskId", message.getTaskId());
        data.put("messageId", message.getMessageId());
        data.put("packageName", message.getPkgName());
        data.put("clientId", message.getClientId());
        data.put("title", message.getTitle());
        data.put("content", message.getContent());
        return data;
    }
}
