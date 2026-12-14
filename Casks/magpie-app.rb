cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6472"
  sha256 arm:   "a48a6f1e32866e7e0732c90cd87d8512c8e1515a62cb99617a671b34885d1982",
         intel: "2c482189350c99b329dbb686e3213f25e7a339a84ff917e575d3d7076542738f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
