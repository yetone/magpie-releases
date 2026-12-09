cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5994"
  sha256 arm:   "a7c71fd14809cfa33d6c5edb7731cb0f8dfdd748d7d47afbf38eab9ecac86aea",
         intel: "25982e1ebd86d0241a890614c372dddcecb5738e5b223f82dfe149ece5f98e04"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
