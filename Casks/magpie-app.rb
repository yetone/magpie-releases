cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6374"
  sha256 arm:   "e52675c91a41c8f3c9fc0db1bc45885a4d8689c4cdf00e6f4c25e3f9bdd557d7",
         intel: "9de6a59b18b6e27ad2cad933e16313ece31fa1112b26126c68aa3cb3e0ed714e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
