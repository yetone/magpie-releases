cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7264"
  sha256 arm:   "7c7e332ba4167d5e3b67f50d76f8d4197d04c460abe64bb69aa33e5bb7dc3b20",
         intel: "224b32cdbfdda8b653146c80e30997b09642abf7559a2b2acf173aa1e199c351"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
