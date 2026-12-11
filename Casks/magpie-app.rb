cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6233"
  sha256 arm:   "8fb0d7d808da7b5b5a1f1fc09be1ab791ab9001d4acf55d22e67f362bb941ee0",
         intel: "adad8c7634e947b90cb6e0cf15642f92dbdf8776d94d35f1f1e35a7912a35f03"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
