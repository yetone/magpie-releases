cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7663"
  sha256 arm:   "c097f05c8052ea74fbd7cdcc82616e861fb6c8d4fc5e26d6fb7efcebf2a7c9e5",
         intel: "a31cba92bab128bbb4c17aa59235043cf088ba91aef23efd1ed8457666f24c39"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
