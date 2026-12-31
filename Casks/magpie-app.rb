cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8111"
  sha256 arm:   "d4dbf9d6ad311611aebdc8f48fdc5584305202aa4d8b16d4e7f4c66efcd24863",
         intel: "4b20a7453c31096c221e437496a7f45d59ab954e6a04d7bebee76ca37c958ec0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
