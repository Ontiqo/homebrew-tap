cask "quidex" do
  version "1.1.0"
  sha256 "2cfedcb9365e9ac2674973afbb51d725a4d7b64611e4fd04376cdb3addea5a96"

  url "https://download.quidex.app/#{version}/quidex-#{version}.dmg"
  name "Quidex"
  desc "Organises files into folders and names by what they are, with local AI models"
  homepage "https://quidex.app/"

  livecheck do
    url "https://download.quidex.app/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "Quidex.app"

  zap trash: [
    "~/Library/Application Support/com.ontiqo.quidex",
    "~/Library/Application Support/Quidex",
    "~/Library/Caches/com.ontiqo.quidex",
    "~/Library/Preferences/com.ontiqo.quidex.plist",
    "~/Library/Saved Application State/com.ontiqo.quidex.savedState",
    "~/Library/WebKit/com.ontiqo.quidex",
  ]
end
