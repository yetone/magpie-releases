cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6162"
  sha256 arm:   "6037a20a7486ca6e7d3594bc7267e49fd1a37885e05596a0df34a768b161a571",
         intel: "84bb729aae1d56e7e162dd1da8fc991dad8e85420ee2c1955cabde1bbd7f92cb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
