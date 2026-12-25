cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7610"
  sha256 arm:   "646c954510fb2ea35614932e68fdc30d5ae1b3cec01e27ed5e8b2069cdf1b1b1",
         intel: "fb1a4482008521bbef50a2e43e0c01c772af4876141f79f2f1c52420cf2f0306"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
