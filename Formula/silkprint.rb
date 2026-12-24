class Silkprint < Formula
  desc "Terminal reader for Markdown, PDFs, and books that also makes typeset PDFs"
  homepage "https://github.com/hyperb1iss/silkprint"
  version "0.1.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.0/silkprint-macos-arm64.tar.gz"
      sha256 "9d8a2b8d12dd6f4a7d04918ab0e6613043214301f5901191650e59a6a1c939a1"
    end
    on_intel do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.0/silkprint-macos-amd64.tar.gz"
      sha256 "187b98329ccb343c8637bd7267288c77a6684196f04c946b0d9ab8622e3c3148"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.0/silkprint-linux-arm64.tar.gz"
      sha256 "3d0566a4af4c23efa80fe6c1ff58e867c69cf4b64c7f0beb310df3dedcd6b6d5"
    end
    on_intel do
      url "https://github.com/hyperb1iss/silkprint/releases/download/v0.1.0/silkprint-linux-amd64.tar.gz"
      sha256 "2c7730bdb69c773499376396c3db82708274d43fd74ac887431edae942989b5e"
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
