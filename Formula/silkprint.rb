class Silkprint < Formula
  desc "Terminal reader for Markdown, PDFs, and books that also makes typeset PDFs"
  homepage "https://github.com/hyperb1iss/silkprint"
  version "0.1.2"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.2/silkprint-macos-arm64.tar.gz"
      sha256 "16cedbf04102a4a3725d3e7c7f2dca0d9c0d8791ea83c68563a1f44102ff5064"
    end
    on_intel do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.2/silkprint-macos-amd64.tar.gz"
      sha256 "f1d30d44157eed65ab5f65ed1cefd808bf738613a8fa0fafce2c29f7f8041d6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.2/silkprint-linux-arm64.tar.gz"
      sha256 "f06092f2fe1a5474a31593ec7ace6dc64367ae53508280e7e1e0ca05322a67f6"
    end
    on_intel do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.2/silkprint-linux-amd64.tar.gz"
      sha256 "0b488cae694370f0b23ed4faf8ea87f4415255c3b0a09f6344c8b83dfca29f5d"
    end
  end

  def install
    bin.install "silkprint", "sp"
    man1.install "man/silkprint.1", "man/sp.1"
    pkgshare.install "licenses"
    zsh_completion.install "completions/_silkprint"
    bash_completion.install "completions/silkprint.bash" => "silkprint"
    bash_completion.install_symlink "silkprint" => "sp"
    fish_completion.install "completions/silkprint.fish"
    fish_completion.install_symlink "silkprint.fish" => "sp.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
    (testpath/"test.md").write "# Hello"
    assert_match "Hello", shell_output("#{bin}/sp test.md")
    system bin/"silkprint", "test.md", "-o", "test.pdf"
    assert_path_exists testpath/"test.pdf"
  end
end
