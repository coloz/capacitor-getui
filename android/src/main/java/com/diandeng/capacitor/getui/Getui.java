package com.diandeng.capacitor.getui;

import android.content.Context;
import com.igexin.sdk.IUserLoggerInterface;
import com.igexin.sdk.PushManager;
import com.igexin.sdk.Tag;
import java.util.List;

public class Getui {

    public void initialize(Context context, boolean debug) {
        PushManager.getInstance().preInit(context);
        PushManager.getInstance().initialize(context);
        if (debug) {
            PushManager.getInstance().setDebugLogger(
                context,
                new IUserLoggerInterface() {
                    @Override
                    public void log(String message) {
                        GetuiPlugin.notifyEvent("debugLog", GetuiPlugin.objectWith("message", message));
                    }
                }
            );
        }
    }

    public String getClientId(Context context) {
        return PushManager.getInstance().getClientid(context);
    }

    public String getVersion(Context context) {
        return PushManager.getInstance().getVersion(context);
    }

    public void setPushEnabled(Context context, boolean enabled) {
        if (enabled) {
            PushManager.getInstance().turnOnPush(context);
        } else {
            PushManager.getInstance().turnOffPush(context);
        }
    }

    public void bindAlias(Context context, String alias) {
        PushManager.getInstance().bindAlias(context, alias);
    }

    public void unbindAlias(Context context, String alias, boolean isSelf) {
        PushManager.getInstance().unBindAlias(context, alias, isSelf);
    }

    public void setTags(Context context, List<String> tags, String sequenceNum) {
        Tag[] tagParams = new Tag[tags.size()];
        for (int i = 0; i < tags.size(); i++) {
            Tag tag = new Tag();
            tag.setName(tags.get(i));
            tagParams[i] = tag;
        }
        PushManager.getInstance().setTag(context, tagParams, sequenceNum);
    }

    public boolean setSilentTime(Context context, int beginHour, int durationHour) {
        return PushManager.getInstance().setSilentTime(context, beginHour, durationHour);
    }

    public boolean sendFeedbackMessage(Context context, String taskId, String messageId, int actionId) {
        return PushManager.getInstance().sendFeedbackMessage(context, taskId, messageId, actionId);
    }
}
