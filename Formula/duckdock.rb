class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.15.0"
  license "MIT" # duckdock's own; the parts it carries: THIRD_PARTY_NOTICES.md

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.15.0/duckdock-linux-x64.gz"
    sha256 "c64822d6275c27cbce9f2145f0778be42d6e3072dffbdfec157f48a81327c786"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.15.0/duckdock-linux-arm64.gz"
    sha256 "d519e84f97a44d2c3cd55cb0c4248f991eda8166703b571beac0abe210db213e"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.15.0/duckdock-darwin-arm64"
    sha256 "2dfbe3db5d4239053f411cb8038596e0cc61798959aac488cd3cc2511eedc4d4"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.15.0/duckdock-linux-x64.gz"
    sha256 "c64822d6275c27cbce9f2145f0778be42d6e3072dffbdfec157f48a81327c786"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.15.0/duckdock-linux-arm64.gz"
    sha256 "d519e84f97a44d2c3cd55cb0c4248f991eda8166703b571beac0abe210db213e"
  end

  resource "notices" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.15.0/THIRD_PARTY_NOTICES.md"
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
