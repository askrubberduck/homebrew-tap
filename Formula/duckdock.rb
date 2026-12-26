class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.14.0"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.14.0/duckdock-linux-x64.gz"
    sha256 "e00b75f63beecc09ac0cfb034c5a87de16e8dd58d9875c6c857a90048e81137e"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.14.0/duckdock-linux-arm64.gz"
    sha256 "5b89c98bb2c66b0e7b2e3f8d99c0c3a46caa6b05192a4c8ebbd03c999e73eca9"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.14.0/duckdock-darwin-arm64"
    sha256 "9be546c2c7ea391d7484b73d141ebb662bbff345956e88b2b8980e5df3e0dac0"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.14.0/duckdock-linux-x64.gz"
    sha256 "e00b75f63beecc09ac0cfb034c5a87de16e8dd58d9875c6c857a90048e81137e"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.14.0/duckdock-linux-arm64.gz"
    sha256 "5b89c98bb2c66b0e7b2e3f8d99c0c3a46caa6b05192a4c8ebbd03c999e73eca9"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.14.0/THIRD_PARTY_NOTICES.md"
    sha256 "310ee8dda406308880cf49e30507d6623b444a9ab9f6cc3814e39244ad5ddd7b"
  end

  def install
    # Raw download keeps its name; Homebrew gunzips the .gz ones to duckdock-linux-<arch>.
    bin.install Dir["duckdock-*"].first => "duckdock"
    chmod 0755, bin/"duckdock" # downloads and gunzip carry no exec bit
    %w[darwin-arm64 linux-x64 linux-arm64].each do |t|
      resource(t).stage { (lib/"duckdock").install Dir["duckdock-*"].first => "duckdock-#{t}" }
    end
    resource("notices").stage { doc.install "THIRD_PARTY_NOTICES.md" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/duckdock --version")
  end
end
