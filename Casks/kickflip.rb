cask "kickflip" do
  version "1.0.0,379"
  sha256 "66cd8c109e8f561622d75a8d4049a14e7ee934153cedaeffb5370e0071dd21f1"

  url "https://github.com/artemovbasil-oss/homebrew-games/releases/download/kickflip-#{version.csv.second}/Kickflip-Mac-#{version.csv.second}.zip"
  name "Kickflip"
  desc "Action runner starring a skateboarding crocodile"
  homepage "https://github.com/artemovbasil-oss/homebrew-games/"

  depends_on macos: ">= :sonoma"

  app "Kickflip.app"
end
