cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7712"
  sha256 arm:   "654d857fd061b096340aa674bd5697fa17cb49a8b8c90cbcd2199fdeab4eff87",
         intel: "bc6e0819b980ce91521d0ee2639f9e02ef0efe347a64de34a04ff892fcbb889d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
