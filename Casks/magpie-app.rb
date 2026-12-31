cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8162"
  sha256 arm:   "090b48bf71ec544a22662c451e6d62b12ca2ee04c3269ea25d45d29fa33807be",
         intel: "149af956591ba374269ff0050d631d3a2a1c12b1ea760c668d80edf8fd8b4fd8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
