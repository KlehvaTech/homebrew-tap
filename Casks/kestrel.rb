cask "kestrel" do
  version "0.2.0"
  sha256 "9e57170ec9cfc76f882390b9652e4e8a00fd8dea4fabf06d5b2af3b545e644d4"

  url "https://kestrel.klehva.com/Kestrel-#{version}.dmg"
  name "Kestrel"
  desc "System health, file search and clean-up"
  homepage "https://kestrel.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Kestrel[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Kestrel.app"

  uninstall quit: "app.kestrel.mac"

  zap trash: [
    "~/Library/Application Support/Kestrel",
    "~/Library/Preferences/app.kestrel.mac.plist",
  ]
end
