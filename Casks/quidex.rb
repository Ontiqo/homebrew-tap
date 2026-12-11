cask "quidex" do
  version "1.0.0"
  sha256 "ab99293e337f9888d890e6be47f15193a102fae2f9d9727c4b668856319cd8ad"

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
