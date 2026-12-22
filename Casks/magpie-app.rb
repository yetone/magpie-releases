cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7078"
  sha256 arm:   "aab1dd703f3cc3c893dba94584c917b92599e5910d5cb7a9da5c559ef5469fbf",
         intel: "fea5023a07ec389c6a1796568ea7df697113cd0f888d88ae122353345df36ff7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
