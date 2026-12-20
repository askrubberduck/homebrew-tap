class Duckdock < Formula
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"
  version "0.11.0"

  # macOS gets the cask, whose app carries this binary. The urls stay outside on_linux: a formula
  # with no url on macOS fails to load, which breaks brew cleanup there.
  depends_on :linux

  on_intel do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.11.0/duckdock-linux-x64.gz"
    sha256 "512353af8046ecaadec5ba1b829b5201c0ca7a4390fa6ebaaced90ff9f67d2be"
  end
  on_arm do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.11.0/duckdock-linux-arm64.gz"
    sha256 "b7f6727fcb78617e9ef59988c9188ab1b7431d4b30874f11f7c157473fb1bbe4"
  end

  # Builds `duckdock host add` copies to remote hosts; it looks in ../lib/duckdock.
  resource "darwin-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.11.0/duckdock-darwin-arm64"
    sha256 "f4e250af423a71d2f593493cf77ab38291ed0254532d6d52ca3967465d12a7c4"
  end

  resource "linux-x64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.11.0/duckdock-linux-x64.gz"
    sha256 "512353af8046ecaadec5ba1b829b5201c0ca7a4390fa6ebaaced90ff9f67d2be"
  end

  resource "linux-arm64" do
    url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.11.0/duckdock-linux-arm64.gz"
    sha256 "b7f6727fcb78617e9ef59988c9188ab1b7431d4b30874f11f7c157473fb1bbe4"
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
