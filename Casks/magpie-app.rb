cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7919"
  sha256 arm:   "f82bc3ae3b6cec7260cc837957d17a7bf22ad7021ee58c7d39fb8ce3f6d1fe87",
         intel: "9b29e2cdc33f42d13c75822bc6abfb21307341d1ce3cfa7c1b1fcafec70c1334"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
