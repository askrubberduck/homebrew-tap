class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.12.0"

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.12.0/duckdock-linux-x64.gz"
    sha256 "7463e41cd87affc941e9741f25dc528def333c1a1faeb794502afdedb1562af5"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.12.0/duckdock-linux-arm64.gz"
    sha256 "3f296e91cb81f37fcb896bc7385a0ee38dfe8c3e1795aa5f3a104aa5d95fa0ca"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.12.0/duckdock-darwin-arm64"
    sha256 "e40cb6213b2aec5cbe850caad5343c00508002547a1f8a81079b3d55046b4923"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.12.0/duckdock-linux-x64.gz"
    sha256 "7463e41cd87affc941e9741f25dc528def333c1a1faeb794502afdedb1562af5"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.12.0/duckdock-linux-arm64.gz"
    sha256 "3f296e91cb81f37fcb896bc7385a0ee38dfe8c3e1795aa5f3a104aa5d95fa0ca"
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
