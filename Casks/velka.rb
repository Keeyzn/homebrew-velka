cask "velka" do
  version "4.0.0"
  sha256 "d70a09e516152fb7bd551cb7f372a7fe608da59529bad79e151c588ad565e665"

  url "https://github.com/Keeyzn/velka-app/releases/download/v#{version}/Velka-mac.zip"
  name "Velka"
  desc "Lightweight Twitch player with video and chat in one window"
  homepage "https://keeyzn.github.io/velka-app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Velka.app"

  zap trash: "~/Library/Application Support/Velka"

  caveats <<~EOS
    Velka is not signed with a paid Apple certificate yet.
    On first launch: try to open Velka once, then go to System Settings >
    Privacy & Security and click Open Anyway.
  EOS
end
