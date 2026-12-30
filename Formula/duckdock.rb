class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.17.1"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/duckdock-linux-x64.gz"
    sha256 "9ec8bd90a3003e33e727a261f677018488700bfa32cd68732f8f52dee9e56e0d"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/duckdock-linux-arm64.gz"
    sha256 "e191e44c047674cc4aa50e09e1d5b1ccb6f80a71e67d3812271e2510eebbc1e4"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/duckdock-darwin-arm64"
    sha256 "3023c2ed3979c998284ca3896518fc0cc7aed6e513b75595a742655434b0e278"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/duckdock-linux-x64.gz"
    sha256 "9ec8bd90a3003e33e727a261f677018488700bfa32cd68732f8f52dee9e56e0d"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/duckdock-linux-arm64.gz"
    sha256 "e191e44c047674cc4aa50e09e1d5b1ccb6f80a71e67d3812271e2510eebbc1e4"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/THIRD_PARTY_NOTICES.md"
    sha256 "dcb4a064b95c058a9a1a92f616c76d327dcde5400c540252d5d5e4ae008eb2d6"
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
