cask "sonalize-daw" do
  version "1.0.7"
  sha256 "d23c84be964589e15b0b5106aaeaa5c13bef00e6cdb5335bd451efb89ce8a919"

  url "https://download.sonalize.app/plugin/#{version}/Sonalize-for-DAWs_#{version}_universal.pkg"
  name "Sonalize for DAWs"
  desc "Audio plug-in that shows how close a part is to another song"
  homepage "https://sonalize.app/plugin"

  livecheck do
    url :homepage
    regex(/Sonalize[._-]for[._-]DAWs[._-](\d+(?:\.\d+)+)[._-]universal\.pkg/i)
  end

  depends_on :macos

  pkg "Sonalize-for-DAWs_#{version}_universal.pkg"

  uninstall pkgutil: "app.sonalize.daw.pkg"
end
