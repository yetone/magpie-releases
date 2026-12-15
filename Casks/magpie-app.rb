cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6594"
  sha256 arm:   "16a5ad33dad067b10bb44a0f66951a7140535ca40f1f8a4227b1a4f9f48b600f",
         intel: "106fcd311f31b002505f30891cc90f125674bbb81740dba86a4cf4b204848b88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
