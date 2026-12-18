cask "muse-switcher" do
  version "1.9.0"
  sha256 "56ba2bf9f33372965bad694754ce32babed6c2c625dce4c2f164c2832e303703"

  url "https://github.com/lucaisgrowing/muse-switcher/releases/download/v#{version}/Muse-Switcher-#{version}-macOS-arm64.dmg"
  name "Muse Switcher"
  desc "Ultra-light native macOS multi-account workstation for Meta Muse and Muse Code"
  homepage "https://museswitcher.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Muse Switcher.app"

  zap trash: [
    "~/Library/Application Support/Muse Switcher",
    "~/Library/Caches/com.lucaisgrowing.muse-switcher",
    "~/Library/Preferences/com.lucaisgrowing.muse-switcher.plist",
    "~/Library/WebKit/com.lucaisgrowing.muse-switcher",
  ]

  caveats <<~EOS
    Muse Switcher is an open-source ad-hoc signed app.
    If macOS Gatekeeper blocks first launch, run:
      xattr -cr "#{appdir}/Muse Switcher.app"
  EOS
end
