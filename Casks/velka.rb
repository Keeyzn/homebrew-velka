cask "velka" do
  version "3.1.2"
  sha256 "b573bf1a4b6939589d171d47f8bb739a1b92b3a31e41499c7ba1227c108bd18b"

  url "https://github.com/Keeyzn/velka-app/releases/download/v#{version}/Velka-mac.dmg"
  name "Velka"
  desc "Lightweight Twitch player with video and chat in one window"
  homepage "https://keeyzn.github.io/velka-app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Velka.app"

  zap trash: "~/Library/Application Support/Velka"

  caveats <<~EOS
    Velka is not signed with a paid Apple certificate yet.
    On first launch: right-click Velka in Applications, choose Open, then confirm.
  EOS
end
