# SECOND MONITOR ROADMAP


================================
builtin
================================
/root/projeto/termux-x11/app/src/main/cpp/recipes/pixman.cmake:60:        "-DHAVE_BUILTIN_CLZ=1"
/root/projeto/termux-x11/app/src/main/cpp/recipes/Xfont2.cmake:41:        "libxfont/src/builtins/dir.c"
/root/projeto/termux-x11/app/src/main/cpp/recipes/Xfont2.cmake:42:        "libxfont/src/builtins/file.c"
/root/projeto/termux-x11/app/src/main/cpp/recipes/Xfont2.cmake:43:        "libxfont/src/builtins/fonts.c"
/root/projeto/termux-x11/app/src/main/cpp/recipes/Xfont2.cmake:44:        "libxfont/src/builtins/fpe.c"
/root/projeto/termux-x11/app/src/main/cpp/recipes/Xfont2.cmake:45:        "libxfont/src/builtins/render.c")
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:752:                    return builtInDisplayPreferences.getBoolean(key, (boolean) defValue);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:759:                    builtInDisplayPreferences.edit().putBoolean(key, v).commit();
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:843:        protected SharedPreferences builtInDisplayPreferences;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:849:            builtInDisplayPreferences = PreferenceManager.getDefaultSharedPreferences(ctx);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:855:            storeSecondaryDisplayPreferencesSeparately = builtInDisplayPreferences.getBoolean("storeSecondaryDisplayPreferencesSeparately", false);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:857:            preferences = (storeSecondaryDisplayPreferencesSeparately && isExternalDisplay) ? secondaryDisplayPreferences : builtInDisplayPreferences;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:862:                builtInDisplayPreferences.edit().putBoolean(k, v).commit();
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:869:                return builtInDisplayPreferences.getBoolean(k, d);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LorieView.java:676:            name = "builtin";

================================
Output
================================
/root/projeto/termux-x11/app/src/main/cpp/recipes/xserver.cmake:279:        "lorie/InitOutput.c"
/root/projeto/termux-x11/app/src/main/aidl/com/termux/x11/ICmdEntryInterface.aidl:6:    ParcelFileDescriptor getLogcatOutput();
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:571:               Rotation rotation, int numOutput, RROutputPtr *outputs) {
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:572:    return (crtc && mode) ? RRCrtcNotify(crtc, mode, x, y, rotation, NULL, numOutput, outputs) : FALSE;
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:582:    RROutputPtr output;
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:600:        || !(output = RROutputCreate(pScreen, pvfb->root.name, sizeof(pvfb->root.name), NULL))
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:602:        || !RROutputSetClones(output, NULL, 0)
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:603:        || !RROutputSetModes(output, &mode, 1, 0)
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:604:        || !RROutputSetCrtcs(output, &crtc, 1)
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:605:        || !RROutputSetConnection(output, RR_Connected)
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:673:    RROutputPtr output = RRFirstOutput(pScreen);
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:691:        RROutputSetModes(output, &mode, 1, 0);
/root/projeto/termux-x11/app/src/main/cpp/lorie/InitOutput.c:701:void InitOutput(ScreenInfo * screen_info, int argc, char **argv) {
/root/projeto/termux-x11/app/src/main/cpp/lorie/cmdentrypoint.c:508:Java_com_termux_x11_CmdEntryPoint_getLogcatOutput(JNIEnv *env, __unused jobject cls) {
/root/projeto/termux-x11/app/src/main/res/values/strings.xml:30:    <string name="lorie_pref_output">Output</string>
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/MainActivity.java:520:                ParcelFileDescriptor logcatOutput = service.getLogcatOutput();
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/MainActivity.java:521:                if (logcatOutput != null)
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/MainActivity.java:522:                    LorieView.startLogcat(logcatOutput.detachFd());
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/CmdEntryPoint.java:26:import java.io.OutputStream;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/CmdEntryPoint.java:151:            System.setErr(new PrintStream(new OutputStream() { public void write(int arg0) {} }));

================================
Display
================================
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/utils/FullscreenWorkaround.java:60:        v.getWindowVisibleDisplayFrame(r);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:55:import android.view.Display;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:132:            actionBar.setDisplayHomeAsUpEnabled(true);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:461:        public void onDisplayPreferenceDialog(@NonNull Preference preference) {
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:486:            } else super.onDisplayPreferenceDialog(preference);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:751:                if ("storeSecondaryDisplayPreferencesSeparately".contentEquals(key))
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:752:                    return builtInDisplayPreferences.getBoolean(key, (boolean) defValue);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:758:                if ("storeSecondaryDisplayPreferencesSeparately".contentEquals(key)) {
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:759:                    builtInDisplayPreferences.edit().putBoolean(key, v).commit();
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:760:                    recheckStoringSecondaryDisplayPreferences();
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:840:        static boolean storeSecondaryDisplayPreferencesSeparately = false;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:843:        protected SharedPreferences builtInDisplayPreferences;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:844:        protected SharedPreferences secondaryDisplayPreferences;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:849:            builtInDisplayPreferences = PreferenceManager.getDefaultSharedPreferences(ctx);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:850:            secondaryDisplayPreferences = ctx.getSharedPreferences("secondary", Context.MODE_PRIVATE);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:851:            recheckStoringSecondaryDisplayPreferences();
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:854:        protected void recheckStoringSecondaryDisplayPreferences() {
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:855:            storeSecondaryDisplayPreferencesSeparately = builtInDisplayPreferences.getBoolean("storeSecondaryDisplayPreferencesSeparately", false);
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:856:            boolean isExternalDisplay = ((WindowManager) ctx.getSystemService(WINDOW_SERVICE)).getDefaultDisplay().getDisplayId() != Display.DEFAULT_DISPLAY;
/root/projeto/termux-x11/app/src/main/java/com/termux/x11/LoriePreferences.java:857:            preferences = (storeSecondaryDisplayPreferencesSeparately && isExternalDisplay) ? secondaryDisplayPreferences : builtInDisplayPreferences;

================================
Screen
================================
