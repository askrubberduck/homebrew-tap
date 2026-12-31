class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.18.1"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.1/duckdock-linux-x64.gz"
    sha256 "8b07471be8a1567369c789031bcc25817e2784f580ded094642410db8df25135"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.1/duckdock-linux-arm64.gz"
    sha256 "42b1b4bdfc0dcb649d458a45bba7eb50daff132760f3a46c042f1af4923e7b8e"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.1/duckdock-darwin-arm64"
    sha256 "fa68ba1e3f6ae45f0ff5c99354ca257a667973b864454aca5c9215a014c75a68"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.1/duckdock-linux-x64.gz"
    sha256 "8b07471be8a1567369c789031bcc25817e2784f580ded094642410db8df25135"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.1/duckdock-linux-arm64.gz"
    sha256 "42b1b4bdfc0dcb649d458a45bba7eb50daff132760f3a46c042f1af4923e7b8e"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.1/THIRD_PARTY_NOTICES.md"
    sha256 "c13b408086d32a77025ed8ba1c5279d2aaf9895b63a2edb20e8f277f521f0180"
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
