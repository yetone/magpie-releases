cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5713"
  sha256 arm:   "dbe0291b89222fc0df2093f44c71330945294033c5b32faa10509d9fb48048c5",
         intel: "18621379eec963322611e5337a7f8e45b339a11d9580c2a7bcde9394d0acf427"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
