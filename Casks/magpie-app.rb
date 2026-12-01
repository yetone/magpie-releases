cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5325"
  sha256 arm:   "d495ea6639b1530a16c3ae7fb293ed00b593399b683ade113376f8f8797e283d",
         intel: "989f9549b38a1b7ec2b9a08c9c4901797ce59d96a5d3c21c2fc95469a23b0780"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
