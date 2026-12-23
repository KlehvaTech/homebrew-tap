cask "lense" do
  version "0.2.0"
  sha256 "6ad47b5f0f7c2216668c245ec639417775fe0a112878178450480fa0ca78436b"

  url "https://lense.klehva.com/Lense-#{version}.dmg"
  name "Lense"
  desc "Voice assistant that operates apps using Claude"
  homepage "https://lense.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Lense[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lense.app"

  uninstall quit: "dev.lense.app"

  zap trash: [
    "~/Library/Application Support/Lense",
    "~/Library/Preferences/dev.lense.app.plist",
  ]
end
