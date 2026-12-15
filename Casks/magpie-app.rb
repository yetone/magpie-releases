cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6576"
  sha256 arm:   "2890fe655e538f06bc9ffdf331a93720a1d4fe28d901996234716eefd93e5ea4",
         intel: "8c4a45db93492d1d4e4459de1bb1e7a6fbe75c1ba054d561a9c86108f228512a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
