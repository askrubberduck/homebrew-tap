class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.13.0"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.13.0/duckdock-linux-x64.gz"
    sha256 "aa830b914681eab467ed0289c1e3971415fae49479bea9c584fb2e4aa65c89c7"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.13.0/duckdock-linux-arm64.gz"
    sha256 "7396f82a19ba0b298d534e579f1693806a52d344062875029773a5aacdfe8299"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.13.0/duckdock-darwin-arm64"
    sha256 "d8d156cfc62d4ceba25b3412d8f5997edaee148c8e661020578bf465d0e7a466"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.13.0/duckdock-linux-x64.gz"
    sha256 "aa830b914681eab467ed0289c1e3971415fae49479bea9c584fb2e4aa65c89c7"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.13.0/duckdock-linux-arm64.gz"
    sha256 "7396f82a19ba0b298d534e579f1693806a52d344062875029773a5aacdfe8299"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.13.0/THIRD_PARTY_NOTICES.md"
    sha256 "2e772fb4b5ad795f94c659a6d1e206400870e8e6a7cc668cd63320fc03fbc481"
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
