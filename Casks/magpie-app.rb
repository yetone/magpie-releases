cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7975"
  sha256 arm:   "f801c5342932337d029b55242be0638ae8cf092d8846954e7dc65a52959d13d4",
         intel: "e9e01ef9c56d7190d5847405367a67be42cd1386c6f4f7c07218d65b17bfab60"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
