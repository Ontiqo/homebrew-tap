cask "echofiles" do
  version "1.6.4"
  sha256 "f5ed24f079aa5ab9bc3445b83c26f99e48818d67da28a13c32a4cce9da524720"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
