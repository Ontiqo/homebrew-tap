cask "sonalize" do
  version "1.0.3"
  sha256 "3fcc762bfd96aa03c90c6550596c7d77c6eec19f63d49b98a144a0a1c3dcfd61"

  url "https://download.sonalize.app/release/#{version}/Sonalize_#{version}_universal.dmg"
  name "Sonalize"
  desc "Compare two songs by harmony, melody, rhythm, sound and shared audio"
  homepage "https://sonalize.app/"

  livecheck do
    url "https://download.sonalize.app/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on :macos

  app "Sonalize.app"

  zap trash: [
    "~/Library/Application Support/app.sonalize",
    "~/Library/Application Support/Sonalize",
    "~/Library/Caches/app.sonalize",
    "~/Library/Preferences/app.sonalize.plist",
    "~/Library/Saved Application State/app.sonalize.savedState",
    "~/Library/WebKit/app.sonalize",
  ]
end
