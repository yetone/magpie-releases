cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6404"
  sha256 arm:   "cf4e728f90180162d37c979a757c85434d3ba9e01a0dd9b344ece53a1cb8c9db",
         intel: "813421270bf3d3e144719ffddecc657297c5f2929d612341830a95c11d4c7993"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
