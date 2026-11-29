cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5134"
  sha256 arm:   "1abdd01e0bda5cd63713f639c9cf48e0c6eae7c22f9e4399b295c65a2bca4c93",
         intel: "623cc6a2ff554235e45d504950101bccbf53e3c70724b68e1646251f8d3ed196"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
