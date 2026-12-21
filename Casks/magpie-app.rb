cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7035"
  sha256 arm:   "8e7254b9114ad8981140d28851b76d3a4baa1b7cfccb8ee017bdc55170144902",
         intel: "2ea0124d48df50219e1ad4cf40d09bc8df9d87dc9196019176846707ea7a1ec0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
