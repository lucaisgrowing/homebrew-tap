cask "muse-switcher" do
  version "1.9.2"
  sha256 "ca72738ff22ab00a24fb9714666d68dac57ef97e984db476a10e401aa41abf12"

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
