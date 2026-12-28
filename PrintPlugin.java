package com.sharnay.billing;
import android.content.Context;
import android.print.PrintManager;
import com.getcapacitor.*;
import com.getcapacitor.annotation.CapacitorPlugin;
@CapacitorPlugin(name = "Print")
public class PrintPlugin extends Plugin {
  @PluginMethod public void print(PluginCall call) {
    getActivity().runOnUiThread(() -> {
      PrintManager m = (PrintManager) getActivity().getSystemService(Context.PRINT_SERVICE);
      m.print("Sharnay Report", getBridge().getWebView().createPrintDocumentAdapter("Sharnay Report"), null);
      call.resolve();
    });
  }
}
