cask "lense" do
  version "0.1.0"
  sha256 "5af3eb7a7c592236775f069d829b97840f0161157bea66fbf8184c5e50944e5f"

  url "https://lense.klehva.com/Lense-#{version}.dmg"
  name "Lense"
  desc "Voice assistant that operates apps using Claude"
  homepage "https://lense.klehva.com/"

  livecheck do
    url :homepage
    regex(/href=.*?Lense[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lense.app"

  uninstall quit: "dev.lense.app"

  zap trash: [
    "~/Library/Application Support/Lense",
    "~/Library/Preferences/dev.lense.app.plist",
  ]
end
