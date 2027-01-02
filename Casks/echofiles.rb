cask "echofiles" do
  version "1.6.5"
  sha256 "978cee152fb2933948daa1fe9fbf0d79f4076d9d00bb967bab319affa89484cd"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
