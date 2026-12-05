cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5726"
  sha256 arm:   "f93e6ca39f978f7886085b9f345e0da3b6b2b5ce1533fdbe05db00fe5559815b",
         intel: "01bfc27fbe9a2d6f6dd9602f6c22e2310861d175136de17c675d8f8f992a6929"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
