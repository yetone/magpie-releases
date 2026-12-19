cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6786"
  sha256 arm:   "bdae1b6339d2ebe0ff1a2fd6ccaf4b7537690c89284eec61e94dd498d3d66712",
         intel: "932259c93d76d294dd8a1ad6f274047748a9f81b286e991b2330e5a5cac12a59"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
