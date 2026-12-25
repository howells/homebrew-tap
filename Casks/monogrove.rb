cask "monogrove" do
  version "0.4.5"
  sha256 "8ab4c77737616e57dc12f85f643acb09a109b321c9795d646163bf7d6e5662bf"

  url "https://github.com/howells/monogrove-releases/releases/download/v#{version}/Monogrove-#{version}.dmg"
  name "Monogrove"
  desc "Find outdated and vulnerable npm packages across your projects"
  homepage "https://monogrove.com/"

  # Monogrove publishes a Sparkle-format appcast even though the native app
  # does not embed the Sparkle framework. This lets Homebrew use its standard
  # appcast parser while Monogrove's signed Go helper validates the same feed.
  livecheck do
    url "https://monogrove.com/appcast.xml"
    strategy :sparkle
  end

  # auto_updates true tells brew that the app handles its own update
  # mechanism (via its native update banner). Without this flag, brew
  # would try to manage updates itself and fight with the in-app flow.
  auto_updates true
  depends_on macos: :tahoe

  app "Monogrove.app"
  # Expose the standalone CLI/TUI binary on PATH. The Swift executable in
  # Contents/MacOS is the GUI entry and should not be invoked as a CLI.
  # The release build script (script/build-release.sh) builds a separate
  # `monogrove` binary from cmd/monogrove and drops it into the bundle's
  # Contents/Resources/. Symlinking from there means
  # `brew install --cask monogrove` installs both surfaces in one step:
  #
  #   /Applications/Monogrove.app           — the GUI
  #   /opt/homebrew/bin/monogrove (symlink) — the CLI/TUI
  binary "#{appdir}/Monogrove.app/Contents/Resources/monogrove"

  # `brew uninstall --zap monogrove` removes these too. We explicitly list
  # the legacy `grove` cache locations as well — early adopters who tried
  # the pre-rename builds would otherwise have orphaned files.
  zap trash: [
    "~/Library/Application Support/Monogrove",
    "~/Library/Caches/grove",
    "~/Library/Caches/Monogrove",
    "~/Library/Caches/monogrove",
    "~/Library/Preferences/com.danielhowells.monogrove.plist",
    "~/Library/Preferences/com.wails.grove.plist",
    "~/Library/Saved Application State/com.danielhowells.monogrove.savedState",
  ]
end
