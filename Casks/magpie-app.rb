cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7393"
  sha256 arm:   "9cb99c7110e2b8dfa0e9173b63c869c9383cc867467e6881db28760cda702347",
         intel: "342d267ce87cf14eaf0955df6c509e95dce18bb84d54d1b927a695453a8a9499"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
