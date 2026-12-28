# Sets the screen to 1280 x 800.
Add-Type @'
using System; using System.Runtime.InteropServices;
public static class Screen {
	[StructLayout(LayoutKind.Sequential, CharSet = CharSet.Ansi)] public struct Mode {
		[MarshalAs(UnmanagedType.ByValTStr, SizeConst = 32)] public string Device; public short Spec, Driver, Size, Extra; public int Fields, X, Y, Turn, Fixed;
		public short Color, Duplex, YRes, TT, Collate; [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 32)] public string Form; public short LogPixels;
		public int Bits, Width, Height, Flags, Frequency, A, B, C, D, E, F, G, H; }
	[DllImport("user32.dll", CharSet = CharSet.Ansi)] public static extern bool EnumDisplaySettings(string device, int number, ref Mode mode);
	[DllImport("user32.dll", CharSet = CharSet.Ansi)] public static extern int ChangeDisplaySettings(ref Mode mode, int flags);
	public static string Set(int width, int height) {
		var mode = new Mode(); mode.Size = (short)Marshal.SizeOf(mode); var all = "";
		for (int n = 0; EnumDisplaySettings(null, n, ref mode); n++) { all += mode.Width + "x" + mode.Height + "x" + mode.Bits + " "; if (mode.Width == width && mode.Height == height && mode.Bits == 32) return "set: " + ChangeDisplaySettings(ref mode, 1); }
		return "no such size, only: " + all; } }
'@
[Screen]::Set(1280, 800) | Out-File C:\lab\screen.log
