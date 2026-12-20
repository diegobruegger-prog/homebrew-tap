cask "cablepeek" do
  version "0.15"
  sha256 "04a00b04223d13be71972dff78dc6c197e7995b49738055f0eade8dbdc7e3fc3"

  url "https://github.com/diegobruegger-prog/cablepeek/releases/download/v#{version}/CablePeek.zip"
  name "CablePeek"
  desc "Shows USB-C link speed or charging wattage next to the port"
  homepage "https://cablepeek.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CablePeek.app"

  uninstall quit: "ch.diegobrugger.cablepeek"

  zap trash: "~/Library/Preferences/ch.diegobrugger.cablepeek.plist"

  caveats <<~EOS
    CablePeek is not notarized. On first launch macOS may block it.
    Open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
