cask "echofiles" do
  version "1.6.3"
  sha256 "c07d6eccd92d81c39bbe5158cf2a9245e9adbb9d17a409aab83f7abb57919c74"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
