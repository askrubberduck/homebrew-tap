class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.10.0"

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.10.0/duckdock-linux-x64.gz"
    sha256 "8aeeb0c1d300c038497682706bdd826b310ae5574bd75e02eaeb529ef7fdfa79"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.10.0/duckdock-linux-arm64.gz"
    sha256 "20c114ad85937bfac4c64ef9d777a8e89a31ee51be9cb57d082cef9936a20985"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.10.0/duckdock-darwin-arm64"
    sha256 "f1b480ab4eff4e9a362efb262e5785a5366e9ab3be59d0f8ce0dee03f66d037a"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.10.0/duckdock-linux-x64.gz"
    sha256 "8aeeb0c1d300c038497682706bdd826b310ae5574bd75e02eaeb529ef7fdfa79"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.10.0/duckdock-linux-arm64.gz"
    sha256 "20c114ad85937bfac4c64ef9d777a8e89a31ee51be9cb57d082cef9936a20985"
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
