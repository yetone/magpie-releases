cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8103"
  sha256 arm:   "631efaac0db0bf5d428f7a53537333463a8e95c471d6f8b88a8bcd18d6c907f3",
         intel: "96339136d7007b08e665f4d6ab4d39b1c29fad4acd53aee38faf541849770f86"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
