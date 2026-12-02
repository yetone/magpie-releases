cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5424"
  sha256 arm:   "05ffcc702a552ec56832cb9e2e5d6e533ca4686181baa0b749d2d1f1789af577",
         intel: "72831f8de3283eebd5029691e2f9567204acb8952cb1f4660b54735260a76fc3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
