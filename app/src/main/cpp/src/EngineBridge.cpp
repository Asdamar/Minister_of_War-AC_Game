#include <jni.h>
#include <android/log.h>
#include <string>

#define LOG_TAG "MinisterOfWar"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

extern "C" JNIEXPORT jstring JNICALL
Java_com_asdamar_ministerofwar_MainActivity_nativeEngineInfo(JNIEnv* env, jobject) {
    LOGI("Minister of War C++20 native engine initialized.");
    const std::string info = "Minister of War Native Engine | C++20 + OpenGL ES 3.0 Ready";
    return env->NewStringUTF(info.c_str());
}
