cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8141"
  sha256 arm:   "824092bda40cf970aa5d50113ba6d8aa1c3b79072419e47ed6a75214ff71ad45",
         intel: "a0c0666b2e43ff662228268eb5b59f383207f4af0ed4fc5ba0bbed6b47a28ddb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
