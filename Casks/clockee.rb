cask "clockee" do
  version "1.3"
  sha256 "01cf88e912bf26e05ceefba323deec8dade73e6a3a2aca93db4f44fefb1141ee"

  url "https://clockee.klehva.com/Clockee-#{version}.dmg"
  name "Clockee"
  desc "Flip clock screen saver"
  homepage "https://clockee.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Clockee[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Clockee.app"

  uninstall quit: "com.klehva.clockee"

  zap trash: [
    "~/Library/Application Support/Clockee",
    "~/Library/Preferences/com.klehva.clockee.plist",
    "~/Library/Screen Savers/Clockee.saver",
  ]
end
