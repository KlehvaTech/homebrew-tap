cask "clockee" do
  version "1.2"
  sha256 "23a44efa434586472a62760cf3aafdd3d6c6c3d5f59a298ec18d575be3133a0f"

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
