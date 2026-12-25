// Another program to drag files from and to, and one that is slow with the clipboard.
using System; using System.Collections.Specialized; using System.Drawing; using System.IO;
using System.Runtime.InteropServices; using System.Threading; using System.Windows.Forms;
public static class Peer {
  [DllImport("user32.dll")] static extern bool OpenClipboard(IntPtr w);
  [DllImport("user32.dll")] static extern bool EmptyClipboard();
  [DllImport("user32.dll")] static extern bool CloseClipboard();
  [DllImport("user32.dll")] static extern IntPtr SetClipboardData(uint f, IntPtr h);
  // Copies, and does not let go for a while.
  public static bool Hold(string text, int ms) {
    for (int i = 0; !OpenClipboard(IntPtr.Zero); i++) { if (i > 50) return false; Thread.Sleep(20); }
    EmptyClipboard(); SetClipboardData(13, Marshal.StringToHGlobalUni(text));
    Thread.Sleep(ms); return CloseClipboard();
  }
  // As a password manager does it.
  public static void Secret(string text) {
    var d = new DataObject(); d.SetText(text);
    d.SetData("ExcludeClipboardContentFromMonitorProcessing", new MemoryStream(new byte[4]));
    Clipboard.SetDataObject(d, true, 10, 50);
  }
  public static void Window(string file, string log) {
    var f = new Form { Text = "Peer", StartPosition = FormStartPosition.Manual, Bounds = new Rectangle(40, 320, 400, 240), TopMost = true };
    var from = new Label { Text = "drag from here", Bounds = new Rectangle(0, 0, 190, 200), BackColor = Color.LightSteelBlue };
    var to = new Label { Text = "drop here", Bounds = new Rectangle(195, 0, 190, 200), BackColor = Color.Wheat, AllowDrop = true };
    from.MouseDown += (s, e) => {
      var list = new StringCollection(); list.Add(file);
      var d = new DataObject(); d.SetFileDropList(list);
      File.AppendAllText(log, "taken: " + from.DoDragDrop(d, DragDropEffects.Copy | DragDropEffects.Move) + "\n");
    };
    to.DragEnter += (s, e) => e.Effect = e.Data.GetDataPresent(DataFormats.FileDrop) ? DragDropEffects.Copy : DragDropEffects.None;
    to.DragDrop += (s, e) => { foreach (var p in (string[])e.Data.GetData(DataFormats.FileDrop)) File.AppendAllText(log, "got: " + p + "\n"); };
    f.Controls.Add(from); f.Controls.Add(to); Application.Run(f);
  }
}
