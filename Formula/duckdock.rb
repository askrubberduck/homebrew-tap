class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.8.1"

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.8.1/duckdock-linux-x64.gz"
    sha256 "7a280937fa7b94911410a19115cf8c0df42fc135621fa34ed9ac9a20c2e7bd4c"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.8.1/duckdock-linux-arm64.gz"
    sha256 "fa473bd23b99bdafb8dba1aa30288c5af3b306e8c050ee127fc5ca3dedc33de0"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.8.1/duckdock-darwin-arm64"
    sha256 "ef92dad8ff1357f6a6763360591a96ce92417b3856cc6076b9f9de4c26a63c74"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.8.1/duckdock-linux-x64.gz"
    sha256 "7a280937fa7b94911410a19115cf8c0df42fc135621fa34ed9ac9a20c2e7bd4c"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.8.1/duckdock-linux-arm64.gz"
    sha256 "fa473bd23b99bdafb8dba1aa30288c5af3b306e8c050ee127fc5ca3dedc33de0"
  end

  def install
    # Raw download keeps its name; Homebrew gunzips the .gz ones to duckdock-linux-<arch>.
    bin.install Dir["duckdock-*"].first => "duckdock"
    chmod 0755, bin/"duckdock" # downloads and gunzip carry no exec bit
    %w[darwin-arm64 linux-x64 linux-arm64].each do |t|
      resource(t).stage { (lib/"duckdock").install Dir["duckdock-*"].first => "duckdock-#{t}" }
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/duckdock --version")
  end
end
