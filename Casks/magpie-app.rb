cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5795"
  sha256 arm:   "8e14f4bfd64568baeddad8b52933b784f53ee592dae42ac9031a3b945b0c47f4",
         intel: "82fc2ecc75ca702fd6f0700d5248b6926ae75f9b620d7e0b3ce6aa6c45ff5b10"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
