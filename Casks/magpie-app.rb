cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7252"
  sha256 arm:   "7d41fd75c8f79cac9296e97548ad1903ad367122c99077cc6c2231f830215d42",
         intel: "14f50cd47b773b3bae5225b02e5547922265a4560946a8a2991602ed7ea3e8cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
