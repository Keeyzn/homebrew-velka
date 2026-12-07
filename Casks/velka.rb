cask "velka" do
  version "3.1.1"
  sha256 "4f27ebd9a2f8a3899df2d5e091b1f9eeac9aa1ceba52c843d865ebba53f8a5de"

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
