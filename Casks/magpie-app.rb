cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6147"
  sha256 arm:   "0c21629e6ef56b2a1a1cd5dab1e078ff14d05ceae41e93ecc27155333aabc741",
         intel: "9c03a816ee5593238068a2fa8ededeefdad5bec9050fc20334b0abcb58349325"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
