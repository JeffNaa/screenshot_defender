package com.jeffnaa.screenshot_defender;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;

import android.app.Activity;

import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;

import org.junit.Test;

import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;

/**
 * Unit tests for the Java portion of this plugin's implementation.
 */
@RunWith(RobolectricTestRunner.class)
public class ScreenshotDefenderPluginTest {
  @Test
  public void onMethodCall_block_returnsSuccess() {
    ScreenshotDefenderPlugin plugin = new ScreenshotDefenderPlugin();

    ActivityPluginBinding binding = mock(ActivityPluginBinding.class);
    Activity activity = mock(Activity.class);
    org.mockito.Mockito.when(binding.getActivity()).thenReturn(activity);
    plugin.onAttachedToActivity(binding);

    final MethodCall call = new MethodCall(Appconfig.blockScreenshot, null);
    MethodChannel.Result mockResult = mock(MethodChannel.Result.class);
    plugin.onMethodCall(call, mockResult);

    verify(mockResult).success(null);
  }

  @Test
  public void onMethodCall_unblock_returnsSuccess() {
    ScreenshotDefenderPlugin plugin = new ScreenshotDefenderPlugin();

    ActivityPluginBinding binding = mock(ActivityPluginBinding.class);
    Activity activity = mock(Activity.class);
    org.mockito.Mockito.when(binding.getActivity()).thenReturn(activity);
    plugin.onAttachedToActivity(binding);

    final MethodCall call = new MethodCall(Appconfig.unBlockScreenshot, null);
    MethodChannel.Result mockResult = mock(MethodChannel.Result.class);
    plugin.onMethodCall(call, mockResult);

    verify(mockResult).success(null);
  }
}
