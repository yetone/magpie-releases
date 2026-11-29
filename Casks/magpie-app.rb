cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5072"
  sha256 arm:   "86d893d736119f52783d5937c9e3264f0dcf265f9748508631244fe009c96626",
         intel: "c263cb8fa3548f831972b16388b9660c12033e8bbb1be24598e4fdb2e9ca4bd0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
