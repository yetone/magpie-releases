cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6466"
  sha256 arm:   "66cee73ec1bb13a53505b78d7ded8a3133cb02cd0f489a60be5f3b3281d74d5d",
         intel: "8c40bba6ee13c382627f2f9476c89d2e6a1ae8f403729cd920f09acf4165dfe5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
