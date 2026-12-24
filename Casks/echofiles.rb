cask "echofiles" do
  version "1.6.0"
  sha256 "b056e040a5a8b5dd0d60d7ca0009f5952cad61ae5b426977fd43d52ac33d40e2"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
