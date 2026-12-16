cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6629"
  sha256 arm:   "a567602ffd68cce519b695bf34b0bff96f6721560d30787b76326efd256ed3d3",
         intel: "22a497fdf77d1ee2bee1b7612bf266d84b9ec3be1606ae855755f10583da5994"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
