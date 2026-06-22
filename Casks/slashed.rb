cask "slashed" do
  version "1.0.1"
  sha256 "95189f2db87e0d0c34f454e0cbe5003514d3fcf26b4b6cfb51f994e7bdf94275"

  url "https://github.com/mertnesvat/homebrew-tap/releases/download/v#{version}/Slashed-#{version}.dmg",
      verified: "github.com/mertnesvat/homebrew-tap/"
  name "Slashed"
  desc "Menu-bar AI text transformer — type //instruction, press a hotkey, rewrite in place"
  homepage "https://github.com/mertnesvat/homebrew-tap"

  depends_on macos: :sonoma # macOS 14+ (symbol form = "this version or newer")
  auto_updates false             # no Sparkle in v1; re-run `brew upgrade` to update

  app "Slashed.app"

  # `zap` cannot remove the Keychain API key or the Accessibility (TCC) grant —
  # those are documented in the app README's uninstall notes.
  zap trash: [
    "~/Library/Application Support/Slashed",
    "~/Library/Preferences/com.StudioNext.Slashed.plist",
    "~/Library/Caches/com.StudioNext.Slashed",
    "~/Library/HTTPStorages/com.StudioNext.Slashed",
    "~/Library/Saved Application State/com.StudioNext.Slashed.savedState",
  ]
end
