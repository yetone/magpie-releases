cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7722"
  sha256 arm:   "4d939f67f8e86029f9d2066f7bfbfe9143213baee42d99e4036380e8ca400e1a",
         intel: "e799cce11478ecdafe7aba76902d5beac64ee147afd2e4ca8195c93e6cd177ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
