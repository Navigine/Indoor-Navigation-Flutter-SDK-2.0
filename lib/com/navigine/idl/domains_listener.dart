import 'dart:ffi';
import 'package:navigine_sdk/com/_library_context.dart' as __lib;
import 'package:navigine_sdk/com/_weak_map.dart' as weak_map;
import 'package:navigine_sdk/com/exception.dart' as exception;
import 'package:navigine_sdk/error.dart';

part 'domains_listener.impl.dart';
/// Callbacks for bootstrap `/mobile/domains` resolution.
/// Referenced from [NavigineSdk].
/// **Note:** The callbacks are invoked in the UI thread.
abstract class DomainsListener {

    /// Called when auth, mobile, client and tracking URLs have been applied.
    void onDomainsUpdated();
    /// Called when `/mobile/domains` failed and no cached config exists for the current origin.
    /// Current internal URLs stay unchanged.
    /// [error] [Error] with message and code 1.
    void onDomainsError(Error error);


}
