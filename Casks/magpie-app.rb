cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8174"
  sha256 arm:   "9a39d436854ae33fc582dd3c2389ee632e7b155131fda0eba95eba9fbf65aea3",
         intel: "d79326844bf5b4dcb55b929f69128b1a32e9b468634733b21863741160a941ba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
