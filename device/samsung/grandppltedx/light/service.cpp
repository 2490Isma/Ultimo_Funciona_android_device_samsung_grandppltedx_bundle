#define LOG_TAG "android.hardware.light@2.0-service.grandppltedx"

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android/hardware/light/2.0/ILight.h>
#include <hidl/HidlTransportSupport.h>

#include <string>

using android::hardware::Return;
using android::hardware::Void;
using android::hardware::configureRpcThreadpool;
using android::hardware::hidl_vec;
using android::hardware::joinRpcThreadpool;
using android::hardware::light::V2_0::ILight;
using android::hardware::light::V2_0::LightState;
using android::hardware::light::V2_0::Status;
using android::hardware::light::V2_0::Type;

static constexpr const char* kBacklightPath = "/sys/class/backlight/panel/brightness";

struct Light : public ILight {
    Return<Status> setLight(Type type, const LightState& state) override {
        if (type != Type::BACKLIGHT) {
            return Status::LIGHT_NOT_SUPPORTED;
        }
        uint32_t color = state.color;
        uint32_t r = (color >> 16) & 0xFF;
        uint32_t g = (color >> 8) & 0xFF;
        uint32_t b = color & 0xFF;
        uint32_t brightness = ((77 * r) + (150 * g) + (29 * b)) >> 8;

        if (!android::base::WriteStringToFile(std::to_string(brightness), kBacklightPath)) {
            PLOG(ERROR) << "Failed to write brightness " << brightness << " to " << kBacklightPath;
            return Status::UNKNOWN;
        }
        return Status::SUCCESS;
    }

    Return<void> getSupportedTypes(getSupportedTypes_cb _hidl_cb) override {
        _hidl_cb(hidl_vec<Type>{Type::BACKLIGHT});
        return Void();
    }
};

int main() {
    configureRpcThreadpool(1, true);
    android::sp<ILight> light = new Light();
    if (light->registerAsService() != android::OK) {
        LOG(ERROR) << "Failed to register ILight service";
        return 1;
    }
    joinRpcThreadpool();
    return 0;
}
