cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8254"
  sha256 arm:   "9eabdfc546703728d8fdc0c88edb9eefe6b0966c609cec57626900070f9cfc7f",
         intel: "86d2acbfeafe5980f3c20a6a9ac4f0ca811439c32f10bcc9d94ac35ff0803ee4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
