cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7017"
  sha256 arm:   "be13de8a485f84ba8163f5c34f9475857fb683ea3cc4abe98877754880cd9976",
         intel: "3b44aba12bd2a2902e4ec49de99e31f483661ec875fbec3fe191fd2156150763"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
