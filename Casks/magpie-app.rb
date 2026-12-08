cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5961"
  sha256 arm:   "56fae6e80a01c52d60107dfe4477caa2a22bc52144718b9e83247edb07b68500",
         intel: "349abe270b5b4a24df43b1a1dd301f806be5bdfc63510b2fe64334b3b2e0feb8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
