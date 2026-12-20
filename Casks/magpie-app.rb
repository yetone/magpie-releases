cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6865"
  sha256 arm:   "cede4cb0cd435a494f0e928c9cd75bd5f8dad50907797c72b3c3f6bc6f61f4d6",
         intel: "89b1dad4ca944929ddb72511cda23132afb30b6bd473d8b1a1005c8048768dd4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
