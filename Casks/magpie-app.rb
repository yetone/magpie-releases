cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5837"
  sha256 arm:   "06776d7eac27777fd1bc3c886b84696f555d29884a89c363de03b43a1889f08e",
         intel: "07e1feb40cee13ad8e6848e5d12058f8f3172719f53e77054649cd3b5acb053b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
