cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5251"
  sha256 arm:   "4de05831b1b77ffb79746db4a2f51fdeaae1259bebcb2afd8f136f7d17c99de1",
         intel: "0082e7ecbd6931c1c5c39b37bd1d66f0190ffed90acbdf0a90d77f04fde6ab7c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
