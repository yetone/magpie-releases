cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6316"
  sha256 arm:   "a24c73099b2a9577dc454805417da7fd8ee14558fb1507d457edbee78ea88adf",
         intel: "aa63a97faccac9f20d1549eeef26fd0f6a7a242050e15b2f5da407a469213669"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
