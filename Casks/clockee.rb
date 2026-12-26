cask "clockee" do
  version "1.0"
  sha256 "8f3d8eb7f6c0dd49c60b075895eeb3dffd621a60a803d4c783cf0f34995cde74"

  url "https://clockee.klehva.com/Clockee-#{version}.dmg"
  name "Clockee"
  desc "Flip clock screen saver"
  homepage "https://clockee.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Clockee[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sonoma

  app "Clockee.app"

  uninstall quit: "com.klehva.clockee"

  zap trash: [
    "~/Library/Preferences/com.klehva.clockee.plist",
    "~/Library/Screen Savers/Clockee.saver",
  ]
end
