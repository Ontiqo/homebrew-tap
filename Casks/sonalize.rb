cask "sonalize" do
  version "1.0.5"
  sha256 "bec385df5ea2bfbeb8d4a62754713cc1bf61d1959e0a5a027dd9b6ae410caa7a"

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
