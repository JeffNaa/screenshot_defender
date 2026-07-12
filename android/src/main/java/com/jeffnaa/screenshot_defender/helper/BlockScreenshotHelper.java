package com.jeffnaa.screenshot_defender.helper;

import android.app.Activity;
import android.view.WindowManager;

public class BlockScreenshotHelper {
    private final Activity activity;

    public BlockScreenshotHelper(Activity activity) {
        this.activity = activity;
    }

    public void block() {
        // Block screenshots and screen recordings.
        activity.getWindow().setFlags(
                WindowManager.LayoutParams.FLAG_SECURE,
                WindowManager.LayoutParams.FLAG_SECURE
        );
    }

    public void unblock() {
        // Allow screenshots and screen recordings.
        activity.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
    }
}