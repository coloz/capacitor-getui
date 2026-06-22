package com.diandeng.capacitor.getui;

import android.Manifest;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.getcapacitor.JSArray;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.annotation.Permission;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONException;

@CapacitorPlugin(
    name = "Getui",
    permissions = { @Permission(alias = "notifications", strings = { Manifest.permission.POST_NOTIFICATIONS }) }
)
public class GetuiPlugin extends Plugin {

    private static final int MAX_PENDING_EVENTS = 50;
    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());
    private static final List<PendingEvent> PENDING_EVENTS = new ArrayList<>();
    private static WeakReference<GetuiPlugin> pluginReference;

    private final Getui implementation = new Getui();

    @Override
    public void load() {
        pluginReference = new WeakReference<>(this);
        flushPendingEvents();
    }

    public static JSObject objectWith(String key, Object value) {
        JSObject object = new JSObject();
        object.put(key, value);
        return object;
    }

    public static void notifyEvent(String eventName, JSObject data) {
        MAIN_HANDLER.post(() -> {
            GetuiPlugin plugin = pluginReference == null ? null : pluginReference.get();
            if (plugin == null) {
                synchronized (PENDING_EVENTS) {
                    if (PENDING_EVENTS.size() >= MAX_PENDING_EVENTS) {
                        PENDING_EVENTS.remove(0);
                    }
                    PENDING_EVENTS.add(new PendingEvent(eventName, data));
                }
                return;
            }
            plugin.notifyListeners(eventName, data, true);
        });
    }

    @PluginMethod
    public void initialize(PluginCall call) {
        boolean debug = Boolean.TRUE.equals(call.getBoolean("debug", false));
        implementation.initialize(appContext(), debug);
        JSObject result = new JSObject();
        result.put("clientId", firstNonEmpty(implementation.getClientId(appContext()), GetuiIntentService.getLastClientId()));
        result.put("version", implementation.getVersion(appContext()));
        call.resolve(result);
    }

    @PluginMethod
    public void getClientId(PluginCall call) {
        JSObject result = new JSObject();
        result.put("clientId", firstNonEmpty(implementation.getClientId(appContext()), GetuiIntentService.getLastClientId()));
        call.resolve(result);
    }

    @PluginMethod
    public void getVersion(PluginCall call) {
        JSObject result = new JSObject();
        result.put("version", implementation.getVersion(appContext()));
        call.resolve(result);
    }

    @PluginMethod
    public void getStatus(PluginCall call) {
        call.unavailable("Getui Android SDK does not expose a synchronous status getter.");
    }

    @PluginMethod
    public void setPushEnabled(PluginCall call) {
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("enabled is required");
            return;
        }
        implementation.setPushEnabled(appContext(), enabled);
        call.resolve();
    }

    @PluginMethod
    public void bindAlias(PluginCall call) {
        String alias = call.getString("alias");
        if (isBlank(alias)) {
            call.reject("alias is required");
            return;
        }
        implementation.bindAlias(appContext(), alias);
        call.resolve();
    }

    @PluginMethod
    public void unbindAlias(PluginCall call) {
        String alias = call.getString("alias");
        if (isBlank(alias)) {
            call.reject("alias is required");
            return;
        }
        boolean isSelf = Boolean.TRUE.equals(call.getBoolean("isSelf", false));
        implementation.unbindAlias(appContext(), alias, isSelf);
        call.resolve();
    }

    @PluginMethod
    public void setTags(PluginCall call) {
        JSArray tagArray = call.getArray("tags");
        if (tagArray == null) {
            call.reject("tags is required");
            return;
        }

        List<String> tags = new ArrayList<>();
        try {
            for (int i = 0; i < tagArray.length(); i++) {
                String tag = tagArray.getString(i);
                if (!isBlank(tag)) {
                    tags.add(tag);
                }
            }
        } catch (JSONException error) {
            call.reject("tags must be a string array", null, error);
            return;
        }

        String sequenceNum = call.getString("sequenceNum", String.valueOf(System.currentTimeMillis()));
        implementation.setTags(appContext(), tags, sequenceNum);
        JSObject result = new JSObject();
        result.put("accepted", true);
        call.resolve(result);
    }

    @PluginMethod
    public void queryTags(PluginCall call) {
        call.unimplemented("queryTags is only implemented on iOS.");
    }

    @PluginMethod
    public void setSilentTime(PluginCall call) {
        Integer beginHour = call.getInt("beginHour");
        Integer durationHour = call.getInt("durationHour");
        if (beginHour == null || durationHour == null) {
            call.reject("beginHour and durationHour are required");
            return;
        }
        boolean accepted = implementation.setSilentTime(appContext(), beginHour, durationHour);
        JSObject result = new JSObject();
        result.put("accepted", accepted);
        call.resolve(result);
    }

    @PluginMethod
    public void setBadge(PluginCall call) {
        call.unimplemented("setBadge is only implemented on iOS.");
    }

    @PluginMethod
    public void resetBadge(PluginCall call) {
        call.unimplemented("resetBadge is only implemented on iOS.");
    }

    @PluginMethod
    public void runBackgroundEnable(PluginCall call) {
        call.unimplemented("runBackgroundEnable is only implemented on iOS.");
    }

    @PluginMethod
    public void setChannelId(PluginCall call) {
        call.unimplemented("setChannelId is only implemented on iOS.");
    }

    @PluginMethod
    public void sendFeedbackMessage(PluginCall call) {
        String taskId = call.getString("taskId");
        String messageId = call.getString("messageId");
        Integer actionId = call.getInt("actionId");
        if (isBlank(taskId) || isBlank(messageId) || actionId == null) {
            call.reject("taskId, messageId, and actionId are required");
            return;
        }
        boolean accepted = implementation.sendFeedbackMessage(appContext(), taskId, messageId, actionId);
        JSObject result = new JSObject();
        result.put("accepted", accepted);
        call.resolve(result);
    }

    @PluginMethod
    public void sendMessage(PluginCall call) {
        call.unimplemented("sendMessage is only implemented on iOS.");
    }

    @PluginMethod
    public void handleApplinkFeedback(PluginCall call) {
        call.unimplemented("handleApplinkFeedback is only implemented on iOS.");
    }

    private Context appContext() {
        return getContext().getApplicationContext();
    }

    private void flushPendingEvents() {
        MAIN_HANDLER.post(() -> {
            List<PendingEvent> events;
            synchronized (PENDING_EVENTS) {
                events = new ArrayList<>(PENDING_EVENTS);
                PENDING_EVENTS.clear();
            }
            for (PendingEvent event : events) {
                notifyListeners(event.name, event.data, true);
            }
        });
    }

    private static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private static String firstNonEmpty(String primary, String fallback) {
        return isBlank(primary) ? fallback : primary;
    }

    private static class PendingEvent {

        final String name;
        final JSObject data;

        PendingEvent(String name, JSObject data) {
            this.name = name;
            this.data = data;
        }
    }
}
