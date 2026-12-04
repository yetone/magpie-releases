cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5609"
  sha256 arm:   "253ec5d33da96ee5f118279b902ec077f0a97956563d930e7a174cccdb182ec3",
         intel: "110d53c9ff1e1f4b55cd52c1b989067311e2d043b65f60b2b867e8cfbae5dc53"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
