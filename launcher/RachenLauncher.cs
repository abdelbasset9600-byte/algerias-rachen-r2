// Rachen R2 v1.0.0 Preview launcher.
// Copyright (C) 2026 Rachen R2 contributors.
// Licensed under GPL-3.0-or-later; see the accompanying LICENSE.
using System;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Text;
using System.Windows.Forms;
using System.Collections.Specialized;

[assembly: System.Reflection.AssemblyTitle("Algerias Rachen R2")]
[assembly: System.Reflection.AssemblyProduct("Algerias Rachen R2")]
[assembly: System.Reflection.AssemblyDescription("Xbox Series X|S research launcher")]
[assembly: System.Reflection.AssemblyCompany("Rachen R2 contributors")]
[assembly: System.Reflection.AssemblyVersion("1.0.0.0")]

internal sealed class RachenLauncher : Form
{
    private readonly TextBox gamePath = new TextBox();
    private readonly ComboBox consoleProfile = new ComboBox();
    private readonly Label status = new Label();

    public RachenLauncher()
    {
        Text = "Algerias Rachen R2";
        AutoScaleMode = AutoScaleMode.Dpi;
        AutoScaleDimensions = new SizeF(96F, 96F);
        ClientSize = new Size(720, 440);
        MinimumSize = new Size(620, 410);
        StartPosition = FormStartPosition.CenterScreen;
        BackColor = Color.FromArgb(18, 21, 29);
        ForeColor = Color.FromArgb(236, 239, 243);
        Font = new Font("Segoe UI", 9F, FontStyle.Regular);

        Label heading = new Label();
        heading.Text = "ALGERIAS RACHEN R2";
        heading.Font = new Font("Segoe UI Semibold", 23F, FontStyle.Bold);
        heading.ForeColor = Color.FromArgb(236, 239, 243);
        heading.Location = new Point(28, 20);
        heading.Size = new Size(360, 44);
        Controls.Add(heading);

        Label edition = new Label();
        edition.Text = "XBOX SERIES X | S  ·  RESEARCH PREVIEW";
        edition.Font = new Font("Segoe UI", 9F, FontStyle.Bold);
        edition.ForeColor = Color.FromArgb(242, 155, 75);
        edition.Location = new Point(31, 68);
        edition.Size = new Size(500, 24);
        Controls.Add(edition);

        Label explainer = new Label();
        explainer.Text = "Choose the title executable from a complete game folder.";
        explainer.Location = new Point(31, 113);
        explainer.Size = new Size(540, 24);
        Controls.Add(explainer);

        gamePath.ReadOnly = true;
        gamePath.Location = new Point(31, 143);
        gamePath.Size = new Size(520, 28);
        gamePath.Anchor = AnchorStyles.Top | AnchorStyles.Left | AnchorStyles.Right;
        gamePath.BackColor = Color.FromArgb(31, 36, 47);
        gamePath.ForeColor = Color.White;
        gamePath.BorderStyle = BorderStyle.FixedSingle;
        Controls.Add(gamePath);

        Button browse = new Button();
        browse.Text = "Browse…";
        browse.Location = new Point(566, 141);
        browse.Size = new Size(120, 31);
        browse.Anchor = AnchorStyles.Top | AnchorStyles.Right;
        browse.FlatStyle = FlatStyle.Flat;
        browse.FlatAppearance.BorderColor = Color.FromArgb(91, 103, 120);
        browse.BackColor = Color.FromArgb(37, 43, 56);
        browse.ForeColor = Color.White;
        browse.Click += BrowseGame;
        Controls.Add(browse);

        Label profileLabel = new Label();
        profileLabel.Text = "Console profile";
        profileLabel.Location = new Point(31, 194);
        profileLabel.Size = new Size(150, 22);
        Controls.Add(profileLabel);

        consoleProfile.DropDownStyle = ComboBoxStyle.DropDownList;
        consoleProfile.Items.Add("Series S — lower memory profile");
        consoleProfile.Items.Add("Series X — higher memory profile");
        consoleProfile.SelectedIndex = 0;
        consoleProfile.Location = new Point(31, 219);
        consoleProfile.Size = new Size(655, 29);
        consoleProfile.Anchor = AnchorStyles.Top | AnchorStyles.Left | AnchorStyles.Right;
        consoleProfile.BackColor = Color.FromArgb(31, 36, 47);
        consoleProfile.ForeColor = Color.White;
        Controls.Add(consoleProfile);

        status.Text = "Cache and saves: %LOCALAPPDATA%\\RachenR2";
        status.Location = new Point(31, 382);
        status.Size = new Size(440, 34);
        status.Anchor = AnchorStyles.Bottom | AnchorStyles.Left | AnchorStyles.Right;
        status.ForeColor = Color.FromArgb(172, 181, 194);
        Controls.Add(status);

        Button run = new Button();
        run.Text = "Run";
        run.Location = new Point(498, 382);
        run.Size = new Size(88, 32);
        run.Anchor = AnchorStyles.Bottom | AnchorStyles.Right;
        run.FlatStyle = FlatStyle.Flat;
        run.FlatAppearance.BorderColor = Color.FromArgb(238, 145, 64);
        run.BackColor = Color.FromArgb(175, 89, 31);
        run.ForeColor = Color.White;
        run.Click += RunTitle;
        Controls.Add(run);
        AcceptButton = run;

        Button exit = new Button();
        exit.Text = "Close";
        exit.Location = new Point(596, 382);
        exit.Size = new Size(90, 32);
        exit.Anchor = AnchorStyles.Bottom | AnchorStyles.Right;
        exit.FlatStyle = FlatStyle.Flat;
        exit.FlatAppearance.BorderColor = Color.FromArgb(91, 103, 120);
        exit.BackColor = Color.FromArgb(37, 43, 56);
        exit.ForeColor = Color.White;
        exit.Click += delegate { Close(); };
        Controls.Add(exit);
        CancelButton = exit;
    }

    private void BrowseGame(object sender, EventArgs e)
    {
        using (OpenFileDialog dialog = new OpenFileDialog())
        {
            dialog.Title = "Select the Xbox Series title executable";
            dialog.Filter = "Executable files (*.exe)|*.exe|All files (*.*)|*.*";
            dialog.CheckFileExists = true;
            dialog.Multiselect = false;
            if (dialog.ShowDialog(this) == DialogResult.OK)
                gamePath.Text = dialog.FileName;
        }
    }

    private void RunTitle(object sender, EventArgs e)
    {
        if (String.IsNullOrWhiteSpace(gamePath.Text) || !File.Exists(gamePath.Text))
        {
            MessageBox.Show(this, "Choose the title executable first.", "Rachen R2", MessageBoxButtons.OK, MessageBoxIcon.Information);
            return;
        }
        string core = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "RachenCore.exe");
        if (!File.Exists(core))
        {
            MessageBox.Show(this, "RachenCore.exe is missing. Keep all Program files together.", "Rachen R2", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return;
        }
        string console = consoleProfile.SelectedIndex == 1 ? "series-x" : "series-s";
        string local = Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData);
        string cache = Path.Combine(local, "RachenR2", "cache");
        string data = Path.Combine(local, "RachenR2", "data");
        try
        {
            Directory.CreateDirectory(cache);
            Directory.CreateDirectory(data);
            ProcessStartInfo start = new ProcessStartInfo();
            start.FileName = core;
            start.Arguments = "run " + QuoteArgument(Path.GetFullPath(gamePath.Text)) + " --console " + console + " --execute";
            start.WorkingDirectory = AppDomain.CurrentDomain.BaseDirectory;
            start.UseShellExecute = false;
            start.CreateNoWindow = false;
            StringDictionary env = start.EnvironmentVariables;
            env["VICTORY_GAME_DIR"] = Path.GetDirectoryName(Path.GetFullPath(gamePath.Text));
            env["VICTORY_CACHE_DIR"] = cache;
            env["VICTORY_DATA_DIR"] = data;
            env["VICTORY_LOG"] = "warn";
            Process.Start(start);
            Close();
        }
        catch (Exception ex)
        {
            MessageBox.Show(this, ex.Message, "Could not start Rachen R2", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }

    private static string QuoteArgument(string value)
    {
        StringBuilder result = new StringBuilder();
        result.Append('"');
        int slashes = 0;
        foreach (char c in value)
        {
            if (c == '\\') { slashes++; continue; }
            if (c == '"')
            {
                result.Append('\\', slashes * 2 + 1);
                result.Append('"');
                slashes = 0;
                continue;
            }
            result.Append('\\', slashes);
            slashes = 0;
            result.Append(c);
        }
        result.Append('\\', slashes * 2);
        result.Append('"');
        return result.ToString();
    }

    [STAThread]
    private static void Main()
    {
        Application.EnableVisualStyles();
        Application.SetCompatibleTextRenderingDefault(false);
        Application.Run(new RachenLauncher());
    }
}
