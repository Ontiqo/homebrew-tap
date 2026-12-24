cask "sonalize" do
  version "1.0.7"
  sha256 "95c5c3f25461a5406d4d0ec730a58948eed9e61504da9807632e7a33dca3ffc9"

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
