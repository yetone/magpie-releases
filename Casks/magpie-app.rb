cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5371"
  sha256 arm:   "cc75d3bcc8f8f33def89b63902b0b5b42862df562a5b31bb6d6d8ec0ae56fbfd",
         intel: "0f48730f64601717259aef98fd4dd99e8497deaac9b2d6ab1b8eb7be57629fb5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
