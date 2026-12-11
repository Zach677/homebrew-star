cask "mitori" do
  version "0.4.0"
  sha256 "5bc8a5b474864dd6cba85d417cefce6ddee58c5bd5e412c745eac3cb20acf861"

  url "https://github.com/Zach677/mitori/releases/download/v#{version}/Mitori-#{version}.dmg"
  name "Mitori"
  desc "Monitor Apple ID store credit balances from the menu bar"
  homepage "https://github.com/Zach677/mitori"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Mitori.app"

  uninstall quit: "dev.zach.mitori"

  zap trash: [
    "~/Library/Application Support/Mitori",
    "~/Library/Preferences/dev.zach.mitori.plist",
  ]
end
