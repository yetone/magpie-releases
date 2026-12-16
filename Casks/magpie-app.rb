cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6626"
  sha256 arm:   "203dc413fef9ecb7376f7c7a5b04cc72b06d78349f2aa12b550459fadabd6077",
         intel: "8fa0d98835107cde07696c5a857e1895dd7e8d41417cf02fee79465132378625"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
