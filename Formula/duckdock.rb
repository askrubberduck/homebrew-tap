class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.18.0"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.0/duckdock-linux-x64.gz"
    sha256 "8ca036905bc0e2a1a1c436e150beaa767415292ed1d20509c90fe59bf7bf7534"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.0/duckdock-linux-arm64.gz"
    sha256 "0fdc03dd04cd68860072dbbdadce03377bc1d96e0b5024873d1ec20b8c6c9d7d"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.0/duckdock-darwin-arm64"
    sha256 "e929da58f2f7050ed3106d0db01542e3d4fcd5ef9f746797cf812fc3f5c65ee7"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.0/duckdock-linux-x64.gz"
    sha256 "8ca036905bc0e2a1a1c436e150beaa767415292ed1d20509c90fe59bf7bf7534"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.0/duckdock-linux-arm64.gz"
    sha256 "0fdc03dd04cd68860072dbbdadce03377bc1d96e0b5024873d1ec20b8c6c9d7d"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.0/THIRD_PARTY_NOTICES.md"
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
