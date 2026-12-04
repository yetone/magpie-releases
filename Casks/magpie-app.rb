cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5642"
  sha256 arm:   "490a216f8a5fb276ce4f0cca0abced96efe114ef00ff6e25e965e2dcc03df00c",
         intel: "3569b5d882ac21fae42f01e6fda831756992698da71e3515a3db2df0e42bf8d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
