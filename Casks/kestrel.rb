cask "kestrel" do
  version "0.1.0"
  sha256 "1f7481df02b84094f0a811c5d56cb414a897158daeb376b8f4b600ccee2c618f"

  url "https://kestrel.klehva.com/Kestrel-#{version}.dmg"
  name "Kestrel"
  desc "System health, file search and clean-up"
  homepage "https://kestrel.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Kestrel[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Kestrel.app"

  uninstall quit: "app.kestrel.mac"

  zap trash: [
    "~/Library/Application Support/Kestrel",
    "~/Library/Preferences/app.kestrel.mac.plist",
  ]
end
