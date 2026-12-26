cask "clockee" do
  version "1.3.1"
  sha256 "f3b2d043840065f88953d16c4557248cf0146b6416b7bc0509085df9aa940ada"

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
