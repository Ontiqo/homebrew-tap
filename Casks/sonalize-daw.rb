cask "sonalize-daw" do
  version "1.0.6"
  sha256 "9ba9ed82e2f3321d245b8c58d22e34987425b6249da04512a4e3367512e7464b"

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
