cask "otaku" do
  version "2.0.0"

  on_arm do
    sha256 "21f59b431a78dbb9b660587d95cfd63d674b744991ab5c4d51a51c223bea834f"
    url "https://github.com/vishnukv64/otaku/releases/download/v#{version}/otaku_#{version}_aarch64.dmg",
        verified: "github.com/vishnukv64/otaku/"
  end

  on_intel do
    sha256 "5bb58817a975b9bd467b25fdf6d660d9125bf10dcaea62659f8c32de3eb8a4de"
    url "https://github.com/vishnukv64/otaku/releases/download/v#{version}/otaku_#{version}_x64.dmg",
        verified: "github.com/vishnukv64/otaku/"
  end

  name "Otaku"
  desc "Anime and manga streaming desktop app"
  homepage "https://github.com/vishnukv64/otaku"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "otaku.app"

  # Otaku is not yet notarized by Apple, so Gatekeeper will refuse to launch
  # the app with a "damaged and can't be opened" error after Homebrew adds the
  # com.apple.quarantine xattr during install. Strip it here so `brew install`
  # leaves the app in a runnable state. This line can be removed once the
  # upstream release workflow signs + notarizes the bundle.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/otaku.app"],
                   sudo:         false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.otaku.player",
    "~/Library/Caches/com.otaku.player",
    "~/Library/Logs/com.otaku.player",
    "~/Library/Preferences/com.otaku.player.plist",
    "~/Library/Saved Application State/com.otaku.player.savedState",
    "~/Library/WebKit/com.otaku.player",
  ]
end
