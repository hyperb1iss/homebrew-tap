class Silkprint < Formula
  desc "Terminal reader for Markdown, PDFs, and books that also makes typeset PDFs"
  homepage "https://github.com/hyperb1iss/silkprint"
  version "0.1.1"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.1/silkprint-macos-arm64.tar.gz"
      sha256 "19f3b3b293a2b2f5ddfc1abe24e348d9204018f65eb72a23178bee631f5876f6"
    end
    on_intel do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.1/silkprint-macos-amd64.tar.gz"
      sha256 "6b9b862b5eb84f90f2192e359668fa58c6385436b3c33dd82c1ca2032cd22642"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.1/silkprint-linux-arm64.tar.gz"
      sha256 "d07478be0e39b7535c3a94b4d330bf610349f0b133bdc7e40263a190e18801c6"
    end
    on_intel do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.1/silkprint-linux-amd64.tar.gz"
      sha256 "0ee16e1da9e20b25e1aa5ca495838f53fdc35049917558ee8f712ee3be676d99"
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
