cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5749"
  sha256 arm:   "2d76371968134fdd4d7bea06bce09b9cd683eb199791595d7452ff7e2b6cf71e",
         intel: "6352918d2937c18bd83c0cec703d3ba5499fd2acb43f41ee9513e5d8fb4c182c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
