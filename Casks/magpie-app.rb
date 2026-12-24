cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7416"
  sha256 arm:   "8442b37c1e3098ae4bfdf5a6eb40e3642e3147ac4dcf525df3bdbc09149cadad",
         intel: "d2c92ddb515edde23846f8b79227c483e85628014a7819a60240af3715e1820f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
