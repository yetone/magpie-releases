cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6461"
  sha256 arm:   "915ad102d3de85831b9f81bc1851d8f4246746e85e0622f6d43c4050c06f2bc8",
         intel: "6fd7d713bf4b07dec5fad36289ae638b11c001407e1e0d19b991656d1c055e55"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
