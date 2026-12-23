cask "tappy" do
  version "1.0"
  sha256 "03e7b4ea00b97eabd67d7db96dccac883c68ae717649462b56896bc7cb655f8f"

  url "https://tappy.klehva.com/Tappy-#{version}.dmg"
  name "Tappy"
  desc "Trackpad edge controls for volume, brightness, media and windows"
  homepage "https://tappy.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Tappy[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :ventura

  app "Tappy.app"

  uninstall quit: "com.klehva.tappy"

  zap trash: "~/Library/Preferences/com.klehva.tappy.plist"
end
