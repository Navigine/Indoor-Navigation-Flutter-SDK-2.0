package com.navigine.sdk.flutter.method_handler;

import com.navigine.sdk.Navigine;
import com.navigine.sdk.flutter.NavigineSdkPlugin;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

import java.util.HashMap;
import java.util.Map;

public class SdkHandler extends BaseMethodHandler {
    private final FlutterPlugin.FlutterPluginBinding binding_;
    private final NavigineSdkPlugin plugin_;

    public SdkHandler(FlutterPlugin.FlutterPluginBinding binding, NavigineSdkPlugin plugin) {
        super(binding, "navigine_sdk");
        binding_ = binding;
        plugin_ = plugin;
    }

    @Override
    public void onMethodCall(MethodCall call, MethodChannel.Result result) {
        switch (call.method) {
            case "init":
                initSdk(call, result);
                break;
            case "onDartVMCreated":
                result.success(plugin_.onDartVmCreated());
                break;
            default:
                result.notImplemented();
                break;
        }
    }

    private void initSdk(MethodCall call, MethodChannel.Result result) {
        Navigine.initialize(binding_.getApplicationContext(), "navigine", false);
        result.success(null);
    }
}
