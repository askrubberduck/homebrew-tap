cask "duckdock" do
  version "0.17.1"
  sha256 "6946092eba3718d4841c3ef80f8972e53e420f1c0ec1aa1de167292e05ee63b6"

  url "https://github.com/askrubberduck/homebrew-tap/releases/download/duckdock-0.17.1/duckdock-macos-arm64.app.zip"
  name "duckdock"
  desc "Run Claude Code, Codex and opencode sessions on your SSH hosts from one TUI"
  homepage "https://github.com/askrubberduck/homebrew-tap"

  depends_on arch: :arm64
  depends_on :macos

  app "duckdock.app"
  # The app's sidecar; it finds the Linux host builds in Contents/Resources.
  binary "#{appdir}/duckdock.app/Contents/MacOS/duckdock"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/duckdock.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.askrubberduck.duckdock",
    "~/Library/Caches/dev.askrubberduck.duckdock",
    "~/Library/HTTPStorages/dev.askrubberduck.duckdock",
    "~/Library/Preferences/dev.askrubberduck.duckdock.plist",
    "~/Library/Saved Application State/dev.askrubberduck.duckdock.savedState",
    "~/Library/WebKit/dev.askrubberduck.duckdock",
  ]

  caveats "duckdock.app is not notarized by Apple; its quarantine flag is removed on install."
end
