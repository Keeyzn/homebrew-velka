cask "velka" do
  version "3.1.0"
  sha256 "05f901f8cdb280be3219d7c6373105e039d60ac7d5a1b73fcd386493875c6a84"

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
