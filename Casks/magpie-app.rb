cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6699"
  sha256 arm:   "0e89a7f36aa077e1146e5f2bf4e663736eca5126d8993437da34f5ed89704828",
         intel: "ecb7981a63fdd6f590cc49124c37317463e70cbf014a5229884d62ab3aff7798"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
