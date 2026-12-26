cask "clockee" do
  version "1.1"
  sha256 "c9bcdd06e384486bbd0082cc53f102a68fdaefc68ff6d531821de264a865f586"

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
