class HtopSilkcircuit < Formula
  desc "Interactive process viewer with the SilkCircuit Neon color scheme"
  homepage "https://htop.dev/"
  url "https://github.com/htop-dev/htop/releases/download/3.5.3/htop-3.5.3.tar.xz"
  sha256 "a8b164386494cb85bb255a415a3f5f80afe7a0c4491da5d113b3a0f951087e65"
  license "GPL-2.0-or-later"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "pkgconf" => :build
  depends_on "ncurses" # enables mouse scroll

  on_linux do
    depends_on "lm-sensors"
  end

  conflicts_with "htop", because: "both install an `htop` binary"

  # htop compiles its color schemes in, so a new one has to be a source patch.
  patch :DATA

  deny_network_access!

  def install
    args = ["--prefix=#{prefix}"]
    args << "--enable-sensors" if OS.linux?
    system "./configure", *args
    system "make", "install"
  end

  def caveats
    <<~EOS
      Pick the theme once and htop remembers it:
        press F2, open Colors, choose SilkCircuit Neon, then F10

      htop needs root to show every process, so run `sudo htop` for the full list.
    EOS
  end

  test do
    # Stock htop resets an unknown scheme to Default, so these indexes only show up when patched.
    (testpath/"htoprc").write "color_scheme=8\n"
    ENV["HTOPRC"] = testpath/"htoprc"
    ENV["TERM"] = "xterm-256color"
    output = pipe_output(bin/"htop", "q", 0)
    assert_match "38;5;122", output
    assert_match "48;5;54", output
  end
end

__END__
--- a/CRT.c
+++ b/CRT.c
@@ -947,8 +947,146 @@
       [DYNAMIC_YELLOW] = A_BOLD | ColorPair(Yellow, Black),
       [DYNAMIC_WHITE] = A_BOLD,
    },
+   [COLORSCHEME_SILKCIRCUIT] = {
+      [RESET_COLOR] = A_NORMAL,
+      [DEFAULT_COLOR] = A_NORMAL,
+      [FUNCTION_BAR] = ColorPair(Black, White),
+      [FUNCTION_KEY] = A_BOLD | ColorPair(Magenta, Black),
+      [PANEL_HEADER_FOCUS] = ColorPair(Black, Green),
+      [PANEL_HEADER_UNFOCUS] = ColorPair(Black, Green),
+      [PANEL_SELECTION_FOCUS] = ColorPair(Black, Cyan),
+      [PANEL_SELECTION_FOLLOW] = ColorPair(Black, Yellow),
+      [PANEL_SELECTION_UNFOCUS] = ColorPair(Black, White),
+      [FAILED_SEARCH] = A_BOLD | ColorPair(White, Red),
+      [FAILED_READ] = A_BOLD | ColorPair(Red, Black),
+      [PAUSED] = A_BOLD | ColorPair(Black, Yellow),
+      [UPTIME] = A_BOLD | ColorPair(White, Black),
+      [BATTERY] = A_BOLD | ColorPair(White, Black),
+      [LARGE_NUMBER] = A_BOLD | ColorPair(Magenta, Black),
+      [METER_SHADOW] = A_BOLD | ColorPairGrayBlack,
+      [METER_TEXT] = ColorPair(Cyan, Black),
+      [METER_VALUE] = A_BOLD | ColorPair(White, Black),
+      [METER_VALUE_ERROR] = A_BOLD | ColorPair(Red, Black),
+      [METER_VALUE_IOREAD] = ColorPair(Green, Black),
+      [METER_VALUE_IOWRITE] = A_BOLD | ColorPair(Blue, Black),
+      [METER_VALUE_NOTICE] = A_BOLD | ColorPair(Magenta, Black),
+      [METER_VALUE_OK] = ColorPair(Green, Black),
+      [METER_VALUE_WARN] = A_BOLD | ColorPair(Yellow, Black),
+      [LED_COLOR] = ColorPair(Cyan, Black),
+      [TASKS_RUNNING] = A_BOLD | ColorPair(Green, Black),
+      [PROCESS] = A_NORMAL,
+      [PROCESS_SHADOW] = A_BOLD | ColorPairGrayBlack,
+      [PROCESS_TAG] = A_BOLD | ColorPair(Yellow, Black),
+      [PROCESS_MEGABYTES] = ColorPair(Cyan, Black),
+      [PROCESS_GIGABYTES] = A_BOLD | ColorPair(Blue, Black),
+      [PROCESS_BASENAME] = A_BOLD | ColorPair(Cyan, Black),
+      [PROCESS_TREE] = ColorPair(Blue, Black),
+      [PROCESS_RUN_STATE] = A_BOLD | ColorPair(Green, Black),
+      [PROCESS_D_STATE] = A_BOLD | ColorPair(Red, Black),
+      [PROCESS_HIGH_PRIORITY] = ColorPair(Red, Black),
+      [PROCESS_LOW_PRIORITY] = ColorPair(Green, Black),
+      [PROCESS_NEW] = A_BOLD | ColorPair(Green, Black),
+      [PROCESS_TOMB] = A_BOLD | ColorPair(Red, Black),
+      [PROCESS_THREAD] = ColorPair(Blue, Black),
+      [PROCESS_THREAD_BASENAME] = A_BOLD | ColorPair(Blue, Black),
+      [PROCESS_COMM] = ColorPair(Magenta, Black),
+      [PROCESS_THREAD_COMM] = A_BOLD | ColorPair(Blue, Black),
+      [PROCESS_PRIV] = ColorPair(Magenta, Black),
+      [BAR_BORDER] = A_BOLD | ColorPair(Blue, Black),
+      [BAR_SHADOW] = A_BOLD | ColorPairGrayBlack,
+      [SWAP] = ColorPair(Magenta, Black),
+      [SWAP_CACHE] = ColorPair(Yellow, Black),
+      [SWAP_FRONTSWAP] = A_BOLD | ColorPairGrayBlack,
+      [GRAPH_1] = A_BOLD | ColorPair(Magenta, Black),
+      [GRAPH_2] = A_BOLD | ColorPair(Blue, Black),
+      [MEMORY_1] = ColorPair(Green, Black),
+      [MEMORY_2] = A_BOLD | ColorPair(Blue, Black),
+      [MEMORY_3] = ColorPair(Cyan, Black),
+      [MEMORY_4] = ColorPair(Magenta, Black),
+      [MEMORY_5] = ColorPair(Yellow, Black),
+      [MEMORY_6] = A_BOLD | ColorPairGrayBlack,
+      [HUGEPAGE_1] = ColorPair(Green, Black),
+      [HUGEPAGE_2] = ColorPair(Yellow, Black),
+      [HUGEPAGE_3] = ColorPair(Magenta, Black),
+      [HUGEPAGE_4] = A_BOLD | ColorPair(Blue, Black),
+      [LOAD_AVERAGE_FIFTEEN] = A_BOLD | ColorPair(Blue, Black),
+      [LOAD_AVERAGE_FIVE] = A_BOLD | ColorPair(Cyan, Black),
+      [LOAD_AVERAGE_ONE] = A_BOLD | ColorPair(White, Black),
+      [LOAD] = A_BOLD | ColorPair(White, Black),
+      [HELP_BOLD] = A_BOLD | ColorPair(Magenta, Black),
+      [HELP_SHADOW] = A_BOLD | ColorPairGrayBlack,
+      [CLOCK] = A_BOLD | ColorPair(White, Black),
+      [DATE] = A_BOLD | ColorPair(White, Black),
+      [DATETIME] = A_BOLD | ColorPair(White, Black),
+      [CHECK_BOX] = ColorPair(Blue, Black),
+      [CHECK_MARK] = A_BOLD | ColorPair(Cyan, Black),
+      [CHECK_TEXT] = A_NORMAL,
+      [HOSTNAME] = A_BOLD | ColorPair(Magenta, Black),
+      [CPU_NICE] = A_BOLD | ColorPair(Blue, Black),
+      [CPU_NICE_TEXT] = A_BOLD | ColorPair(Blue, Black),
+      [CPU_NORMAL] = ColorPair(Cyan, Black),
+      [CPU_SYSTEM] = ColorPair(Magenta, Black),
+      [CPU_IOWAIT] = A_BOLD | ColorPairGrayBlack,
+      [CPU_IRQ] = ColorPair(Yellow, Black),
+      [CPU_SOFTIRQ] = ColorPair(Red, Black),
+      [CPU_STEAL] = ColorPair(Green, Black),
+      [CPU_GUEST] = ColorPair(Green, Black),
+      [GPU_ENGINE_1] = ColorPair(Cyan, Black),
+      [GPU_ENGINE_2] = ColorPair(Magenta, Black),
+      [GPU_ENGINE_3] = A_BOLD | ColorPair(Blue, Black),
+      [GPU_ENGINE_4] = ColorPair(Green, Black),
+      [GPU_RESIDUE] = ColorPair(Yellow, Black),
+      [PANEL_EDIT] = ColorPair(Black, Yellow),
+      [SCREENS_OTH_BORDER] = A_BOLD | ColorPairGrayBlack,
+      [SCREENS_OTH_TEXT] = A_BOLD | ColorPairGrayBlack,
+      [SCREENS_CUR_BORDER] = ColorPair(Black, Green),
+      [SCREENS_CUR_TEXT] = A_BOLD | ColorPair(Black, Green),
+      [PRESSURE_STALL_THREEHUNDRED] = A_BOLD | ColorPair(Blue, Black),
+      [PRESSURE_STALL_SIXTY] = A_BOLD | ColorPair(Cyan, Black),
+      [PRESSURE_STALL_TEN] = A_BOLD | ColorPair(White, Black),
+      [FILE_DESCRIPTOR_USED] = ColorPair(Green, Black),
+      [FILE_DESCRIPTOR_MAX] = A_BOLD | ColorPair(Blue, Black),
+      [ZFS_MFU] = A_BOLD | ColorPair(Blue, Black),
+      [ZFS_MRU] = ColorPair(Yellow, Black),
+      [ZFS_ANON] = ColorPair(Magenta, Black),
+      [ZFS_HEADER] = ColorPair(Cyan, Black),
+      [ZFS_OTHER] = ColorPair(Magenta, Black),
+      [ZFS_COMPRESSED] = A_BOLD | ColorPair(Blue, Black),
+      [ZFS_RATIO] = ColorPair(Magenta, Black),
+      [ZRAM_COMPRESSED] = A_BOLD | ColorPair(Blue, Black),
+      [ZRAM_UNCOMPRESSED] = ColorPair(Yellow, Black),
+      [DYNAMIC_GRAY] = A_BOLD | ColorPairGrayBlack,
+      [DYNAMIC_DARKGRAY] = A_BOLD | ColorPairGrayBlack,
+      [DYNAMIC_RED] = ColorPair(Red, Black),
+      [DYNAMIC_GREEN] = ColorPair(Green, Black),
+      [DYNAMIC_BLUE] = A_BOLD | ColorPair(Blue, Black),
+      [DYNAMIC_CYAN] = ColorPair(Cyan, Black),
+      [DYNAMIC_MAGENTA] = ColorPair(Magenta, Black),
+      [DYNAMIC_YELLOW] = ColorPair(Yellow, Black),
+      [DYNAMIC_WHITE] = ColorPair(White, Black),
+   },
 };
 
+// SilkCircuit Neon as xterm-256 indexes. Terminals with fewer colors keep the ANSI pairs.
+static const struct {
+   short int pair;
+   short int fg;
+   short int bg;
+} CRT_silkCircuitPairs[] = {
+   { ColorIndex(Red, Black), 203, -1 },     // red #ff6363
+   { ColorIndex(Green, Black), 84, -1 },    // green #50fa7b
+   { ColorIndex(Yellow, Black), 228, -1 },  // yellow #f1fa8c
+   { ColorIndex(Blue, Black), 171, -1 },    // purple #e135ff
+   { ColorIndex(Magenta, Black), 201, -1 }, // pink #ff00ff
+   { ColorIndex(Cyan, Black), 122, -1 },    // cyan #80ffea
+   { ColorIndexGrayBlack, 102, -1 },        // gray #768d8d
+   { ColorIndex(Black, Green), 207, 235 },  // header: pink_bright on bg_statusline
+   { ColorIndex(Black, White), 189, 235 },  // function bar: fg_dark on bg_statusline
+   { ColorIndex(Black, Cyan), 122, 54 },    // selection: cyan on dark violet
+   { ColorIndex(Black, Yellow), 228, 54 },  // follow: yellow on dark violet
+   { ColorIndex(White, Red), 203, 235 },    // failed search: red on bg_statusline
+};
+
 static bool CRT_retainScreenOnExit = false;
 
 int CRT_scrollHAmount = 5;
@@ -1361,6 +1499,11 @@
    init_pair(ColorIndexGrayBlack, grayBlackFg, grayBlackBg);
 
    init_pair(ColorIndexWhiteDefault, White, -1);
+
+   if (colorScheme == COLORSCHEME_SILKCIRCUIT && COLORS >= 256) {
+      for (size_t i = 0; i < ARRAYSIZE(CRT_silkCircuitPairs); i++)
+         init_pair(CRT_silkCircuitPairs[i].pair, CRT_silkCircuitPairs[i].fg, CRT_silkCircuitPairs[i].bg);
+   }
 
    CRT_colors = CRT_colorSchemes[colorScheme];
 }
--- a/CRT.h
+++ b/CRT.h
@@ -38,6 +38,7 @@
    COLORSCHEME_BLACKNIGHT,
    COLORSCHEME_BROKENGRAY,
    COLORSCHEME_NORD,
+   COLORSCHEME_SILKCIRCUIT,
    LAST_COLORSCHEME
 } ColorScheme;
 
--- a/ColorsPanel.c
+++ b/ColorsPanel.c
@@ -38,6 +38,7 @@
    "Black Night",
    "Broken Gray",
    "Nord",
+   "SilkCircuit Neon",
    NULL
 };
 
