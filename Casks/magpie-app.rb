cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7897"
  sha256 arm:   "ecf84beaaf316a00eeda86e8799c2110041de1db89baffcce3afbf284586b53e",
         intel: "43f6ad50139c6d04209d88a2393470e751c456a1703c71da8866cd912ecd85df"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
