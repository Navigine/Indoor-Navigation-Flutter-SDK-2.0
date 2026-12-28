part of 'oauth_provider.dart';

// OauthProvider "private" section, not exported.

extension OauthProviderImpl on OauthProvider {
    static int toInt(OauthProvider e) => e.index;

    static OauthProvider fromInt(int val) {
        if (val < 0 || val >= OauthProvider.values.length) {
          throw StateError('Invalid numeric value $val for OauthProvider enum.');
        }
        return OauthProvider.values[val];
    }

    static OauthProvider? fromPointer(Pointer<Void> ptr, {bool needFree = true}) {
        if (ptr == nullptr) {
          return null;
        }
        final result = fromInt(ptr.cast<Int32>().value);
        if (needFree) {
          malloc.free(ptr);
        }
        return result;
    }

    static Pointer<Void> toPointer(OauthProvider? val) {
        if (val == null) {
          return nullptr;
        }
        final result = malloc<Int32>();
        result.value = toInt(val);
        return result.cast();
    }
}

// End of OauthProvider "private" section.
