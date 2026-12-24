cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7505"
  sha256 arm:   "d4257fbc6ed964e19ffc2f32bb8982c297b0eca7044ac8d0e95398df2defdd17",
         intel: "0a2dd901d6fb9f76a492eb566afb896218284ad342651141ba83184c18374047"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
