class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.9.0"

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.9.0/duckdock-linux-x64.gz"
    sha256 "47272922aa6816a170d725d019cd4dc9d46c1169cd76878a0741312abc83553f"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.9.0/duckdock-linux-arm64.gz"
    sha256 "07134c9e9049d31d3daf011a7d4e931748447b0ef151df2f8a229b3b9e18f78c"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.9.0/duckdock-darwin-arm64"
    sha256 "4aa7f3e736b9d44b5fbc5bceda265ce8245fa7bdaedaaeaa2e69f027dc726dd4"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.9.0/duckdock-linux-x64.gz"
    sha256 "47272922aa6816a170d725d019cd4dc9d46c1169cd76878a0741312abc83553f"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.9.0/duckdock-linux-arm64.gz"
    sha256 "07134c9e9049d31d3daf011a7d4e931748447b0ef151df2f8a229b3b9e18f78c"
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
