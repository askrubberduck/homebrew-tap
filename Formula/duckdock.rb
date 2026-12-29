class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.16.0"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.16.0/duckdock-linux-x64.gz"
    sha256 "7d507cd3fab7548afed334d1aa76bd6149b1d99651cf44e05c1ce53a80181f6a"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.16.0/duckdock-linux-arm64.gz"
    sha256 "66a68b1f15d0c41f04be4cd763a88c56e6bc71ea8f9b608ac0dc19f395696aeb"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.16.0/duckdock-darwin-arm64"
    sha256 "a0b0d03d9866b509c43b557a782105ed50538d1a65228c079927615e7c32d879"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.16.0/duckdock-linux-x64.gz"
    sha256 "7d507cd3fab7548afed334d1aa76bd6149b1d99651cf44e05c1ce53a80181f6a"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.16.0/duckdock-linux-arm64.gz"
    sha256 "66a68b1f15d0c41f04be4cd763a88c56e6bc71ea8f9b608ac0dc19f395696aeb"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.16.0/THIRD_PARTY_NOTICES.md"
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
