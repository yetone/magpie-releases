cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5781"
  sha256 arm:   "f38357b7508d6a79e616e50ab8b56f8a9e4d6e561a1b0bd6bffe05283e6e7c60",
         intel: "bdfb3bca55208419aca2bda1c52ec257110fff2befbf3d9394e78ddb18c00e1c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
