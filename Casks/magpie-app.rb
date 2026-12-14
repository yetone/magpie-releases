cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6448"
  sha256 arm:   "ae2100fe767065f31d8b6f6879ca0735bc9fe1db72fbd6b950113c08d5d58838",
         intel: "81838587df54213169fe34ca27fe86d396db0493e8119d70445e35d8f589e483"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
