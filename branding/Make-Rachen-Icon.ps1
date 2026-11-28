param([Parameter(Mandatory=$true)][string]$OutputDirectory)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$code = @"
using System;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;
public static class RachenIconMaker {
  static byte[] Png(int n) {
    using (Bitmap b = new Bitmap(n, n, PixelFormat.Format32bppArgb))
    using (Graphics g = Graphics.FromImage(b)) {
    g.SmoothingMode = SmoothingMode.AntiAlias;
    g.InterpolationMode = InterpolationMode.HighQualityBicubic;
    g.PixelOffsetMode = PixelOffsetMode.HighQuality;
    g.Clear(Color.Transparent);
    RectangleF box = new RectangleF(n*.045f,n*.045f,n*.91f,n*.91f);
    using (GraphicsPath bg = new GraphicsPath()) {
      float r=n*.18f;
      bg.AddArc(box.X,box.Y,r,r,180,90); bg.AddArc(box.Right-r,box.Y,r,r,270,90);
      bg.AddArc(box.Right-r,box.Bottom-r,r,r,0,90); bg.AddArc(box.X,box.Bottom-r,r,r,90,90); bg.CloseFigure();
      using (LinearGradientBrush brush = new LinearGradientBrush(box,Color.FromArgb(34,43,59),Color.FromArgb(8,10,16),90f)) g.FillPath(brush,bg);
      using (Pen border = new Pen(Color.FromArgb(125,164,178,194),Math.Max(1f,n*.012f))) g.DrawPath(border,bg);
    }
    using (GraphicsPath glyph = new GraphicsPath(FillMode.Alternate)) {
      glyph.AddPolygon(new PointF[] {
        new PointF(n*.19f,n*.11f),new PointF(n*.62f,n*.11f),new PointF(n*.78f,n*.20f),
        new PointF(n*.78f,n*.40f),new PointF(n*.68f,n*.49f),new PointF(n*.87f,n*.88f),
        new PointF(n*.64f,n*.88f),new PointF(n*.47f,n*.54f),new PointF(n*.40f,n*.54f),
        new PointF(n*.40f,n*.88f),new PointF(n*.19f,n*.88f)
      });
      glyph.AddPolygon(new PointF[] {
        new PointF(n*.40f,n*.22f),new PointF(n*.59f,n*.22f),new PointF(n*.66f,n*.27f),
        new PointF(n*.66f,n*.34f),new PointF(n*.60f,n*.39f),new PointF(n*.40f,n*.39f)
      });
      GraphicsState state=g.Save(); g.TranslateTransform(n*.012f,n*.024f);
      using (SolidBrush shadow=new SolidBrush(Color.FromArgb(180,0,0,0))) g.FillPath(shadow,glyph);
      g.Restore(state);
      using (Pen outline=new Pen(Color.FromArgb(255,14,18,25),Math.Max(1f,n*.045f))) { outline.LineJoin=LineJoin.Round; g.DrawPath(outline,glyph); }
      RectangleF metalBox=new RectangleF(n*.1f,n*.08f,n*.72f,n*.76f);
      using (LinearGradientBrush metal=new LinearGradientBrush(metalBox,Color.FromArgb(255,252,245,222),Color.FromArgb(255,137,153,169),LinearGradientMode.Vertical)) g.FillPath(metal,glyph);
      using (Pen inner=new Pen(Color.FromArgb(190,255,255,255),Math.Max(1f,n*.009f))) { inner.LineJoin=LineJoin.Round; g.DrawPath(inner,glyph); }
    }
    PointF[] slash = new PointF[] { new PointF(n*.59f,n*.78f),new PointF(n*.91f,n*.665f),new PointF(n*.91f,n*.755f),new PointF(n*.64f,n*.86f) };
    using (LinearGradientBrush amber=new LinearGradientBrush(new RectangleF(n*.59f,n*.66f,n*.34f,n*.22f),Color.FromArgb(255,255,185,84),Color.FromArgb(255,214,80,43),LinearGradientMode.ForwardDiagonal)) g.FillPolygon(amber,slash);
    using (MemoryStream m=new MemoryStream()) { b.Save(m,ImageFormat.Png); return m.ToArray(); }
    }
  }
  public static void Save(string directory) {
    Directory.CreateDirectory(directory);
    int[] sizes=new int[]{256};
    byte[][] pngs=new byte[sizes.Length][];
    for(int i=0;i<sizes.Length;i++) pngs[i]=Png(sizes[i]);
    string ico=Path.Combine(directory,"RachenR2.ico");
    using(FileStream fs=new FileStream(ico,FileMode.Create,FileAccess.Write))
    using(BinaryWriter w=new BinaryWriter(fs)) {
      w.Write((ushort)0); w.Write((ushort)1); w.Write((ushort)sizes.Length);
      int offset=6+16*sizes.Length;
      for(int i=0;i<sizes.Length;i++) {
        int s=sizes[i]; w.Write((byte)(s==256?0:s)); w.Write((byte)(s==256?0:s)); w.Write((byte)0); w.Write((byte)0);
        w.Write((ushort)1); w.Write((ushort)32); w.Write((uint)pngs[i].Length); w.Write((uint)offset); offset+=pngs[i].Length;
      }
      for(int i=0;i<pngs.Length;i++) w.Write(pngs[i]);
    }
    File.WriteAllBytes(Path.Combine(directory,"RachenR2.png"),pngs[pngs.Length-1]);
  }
}
"@
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$candidates = @()
if (Test-Path -LiteralPath $vswhere) {
    $vs = & $vswhere -latest -products '*' -property installationPath
    if ($vs) { $candidates += (Join-Path $vs 'MSBuild\Current\Bin\Roslyn\csc.exe') }
}
$candidates += (Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe')
$candidates += (Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe')
$csc = $candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $csc) { throw 'C# compiler not found for icon generation.' }
$temp = Join-Path $env:TEMP 'rachen-r2-icon-build'
New-Item -ItemType Directory -Force -Path $temp | Out-Null
$source = Join-Path $temp 'RachenIconMaker.cs'
$exe = Join-Path $temp 'RachenIconMaker.exe'
Set-Content -LiteralPath $source -Value ($code + "`r`ninternal static class Program { static void Main(string[] args) { RachenIconMaker.Save(args[0]); } }") -Encoding UTF8
& $csc /nologo /target:exe /platform:x64 "/out:$exe" /reference:System.Drawing.dll $source
if ($LASTEXITCODE -ne 0) { throw 'C# compilation failed for icon generation.' }
$process = Start-Process -FilePath $exe -ArgumentList @((Resolve-Path -LiteralPath $OutputDirectory).Path) -Wait -PassThru -NoNewWindow
if ($process.ExitCode -ne 0) { throw "Icon generator exited with code $($process.ExitCode)." }
