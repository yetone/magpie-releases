cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6071"
  sha256 arm:   "9e194f1842f96fbb75008c2992f2880f8285188ac08ab6095b6a5fd481743359",
         intel: "352352a40277363730b501f8352cf4b60da28f2b4f5eef23dd475560dfe1a103"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
