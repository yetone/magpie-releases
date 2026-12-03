cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5535"
  sha256 arm:   "584a31063d27d085aac5267adb6ff236778a67f3ba5edeebdf5701bf27f8d02b",
         intel: "e64432a1c65f58eafc097387739c4363ad8623bfdff634a381fe6f9232916a46"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
