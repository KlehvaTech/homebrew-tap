cask "tappy" do
  version "1.2"
  sha256 "725fdf82a6cd1dacde3c426a24d6614b8e659d303653a908affeea94fcdb4b8f"

  url "https://tappy.klehva.com/Tappy-#{version}.dmg"
  name "Tappy"
  desc "Trackpad edge controls for volume, brightness, media and windows"
  homepage "https://tappy.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Tappy[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tappy.app"

  uninstall quit: "com.klehva.tappy"

  zap trash: "~/Library/Preferences/com.klehva.tappy.plist"
end
