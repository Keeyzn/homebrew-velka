cask "velka" do
  version "4.0.0"
  sha256 "6a23369e46dd186ed250202462202354b94b92ba475bf9c67b00a141fcd9177b"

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
    On first launch: try to open Velka once, then go to System Settings >
    Privacy & Security and click Open Anyway.
  EOS
end
