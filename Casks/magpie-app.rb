cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6312"
  sha256 arm:   "8093eb602a7e1c83e8b3e2f4a260e87d969961ff8f50bbe1231604707e960ce1",
         intel: "53fb612b3ec37afca9ab54070993a8a7662d01e3a9688a66ce1808fed87d0e83"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
