cask "sonalize-daw" do
  version "1.1.0"
  sha256 "63c1decb0781ed193956f4b1a5774e9c5033db7ba4028238cde25be29d96a3a1"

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
