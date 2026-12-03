cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5511"
  sha256 arm:   "749bc998e4467ca461077e0653d7b9fda5ba4fb512794416199c2fdea742d2e0",
         intel: "bd08b3c1d4b77e527979acd2981bc232a9a2789c68170e3b28340a583cc8329f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
