cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5415"
  sha256 arm:   "f4a71c193ca0bb0efe642034f785e7a268f27eaba8eedab688539b2b3ef7c444",
         intel: "d7072bdaa35720839bbd701363d643ab57e6511c2cb09c6d0e09ca4553dca353"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
