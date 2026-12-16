cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6606"
  sha256 arm:   "bc5fb82c021effb876c61eba2744bbe5a14552c673fc5f5af0aab2c3ac03b1c6",
         intel: "8fa0cf52f3b501058bd494fb72f285643421237031daf5482f93fc658136d18c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
