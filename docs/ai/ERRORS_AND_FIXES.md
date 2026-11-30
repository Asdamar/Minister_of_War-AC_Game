# سجل الأخطاء والدروس المستفادة (Errors & Fixes)
1. **الدخان:** لا تستخدم `GL_POINTS` أو مربعات؛ استخدم 3D Instanced Billboards مع فرز Back-to-Front وفصل Alpha عن Additive.
2. **هبوط FPS:** لا تضع `discard` أو `dFdx` في شيدر الأرض/المجسمات الصلبة؛ افصل الشيدرز واستخدم `mediump`.
3. **MSAA و EGL:** لا تُجبر MSAA أو EGL صارم؛ استخدم `FallbackEglChooser` و `PixelFormat.OPAQUE`.
4. **جيش 1,000 وحدة:** استخدم GPU Instancing بالحجم الفعلي للدفعة + Frustum Culling + LOD + Spatial Hash Grid O(N).
5. **تعدد الخيوط:** خيط المنطق (60Hz) هو الكاتب الوحيد مع Triple Buffering بدون لمس مخزن القراءة أثناء Reset.
6. **الصوت:** Voice Budgeting بـ 7 قنوات فقط (محرك وجنزير واحد بأولوية 10 + فاصل أمان لكل فئة).
7. **الكاميرا والرام:** اقفل السحب الأحادي بعد Pinch Zoom، وفرّغ مصفوفات الصور الخام فور رفعها للـ GPU (أجهزة 3GB رام).
