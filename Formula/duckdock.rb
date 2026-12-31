class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.18.2"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.2/duckdock-linux-x64.gz"
    sha256 "82ba2896ee30b73007a449075005297ee76f1d36d7496d5af9c1429c166b78a1"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.2/duckdock-linux-arm64.gz"
    sha256 "bace695cafdf3b11e742741e6ac9f063298f75bb1833390206ddd463667288b1"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.2/duckdock-darwin-arm64"
    sha256 "2650c6a7761ce75cb6cadb21b7468c97233d4c4de63a73cbd73cca28a7f5e7ec"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.2/duckdock-linux-x64.gz"
    sha256 "82ba2896ee30b73007a449075005297ee76f1d36d7496d5af9c1429c166b78a1"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.2/duckdock-linux-arm64.gz"
    sha256 "bace695cafdf3b11e742741e6ac9f063298f75bb1833390206ddd463667288b1"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.18.2/THIRD_PARTY_NOTICES.md"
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
