class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.18.5"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.5/duckdock-linux-x64.gz"
    sha256 "f3b865a85482f2311b9f9e90d1c05b7c7e2e62abbcb19713b116b0dcda0910e5"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.5/duckdock-linux-arm64.gz"
    sha256 "1d1a4b906ac5f91a6fdbf65a0ae921ec38e5bbd55bf6a5b6759722792abbfd55"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.5/duckdock-darwin-arm64"
    sha256 "2e471fe4e9d93abf2a7cbd5b91c9d3da0762ee56a0b97bd8bab6640d646a36fc"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.5/duckdock-linux-x64.gz"
    sha256 "f3b865a85482f2311b9f9e90d1c05b7c7e2e62abbcb19713b116b0dcda0910e5"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.5/duckdock-linux-arm64.gz"
    sha256 "1d1a4b906ac5f91a6fdbf65a0ae921ec38e5bbd55bf6a5b6759722792abbfd55"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.5/THIRD_PARTY_NOTICES.md"
    sha256 "094c43408d5f116a7a13facb70a88358f612525d1b31d345d69f3fc0b693cc85"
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
