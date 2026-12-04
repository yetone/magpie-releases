cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5563"
  sha256 arm:   "1951c0eb8af6a82969789e0325037e8f2bb0f3de7b69fb04207577dffa101a1d",
         intel: "42723930494e91a310ca63f960a4eb05d73530dd15cedad72a9abd51d31e70a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
