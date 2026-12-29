cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7950"
  sha256 arm:   "479704b9d7d3e8114f6839cecd6fea60b9c23ec24b71dfb825420f6203eba797",
         intel: "db06d7d4888d6683700596cc6819002a718796404420056650114067b1ca2b6c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
