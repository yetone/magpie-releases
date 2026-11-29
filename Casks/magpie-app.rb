cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5102"
  sha256 arm:   "6a0b159013c57b63848c896631e333472163e6f62d6ee79b5ae2189bdcda2ce0",
         intel: "2209bbdde2292cc19f1630743b80f7f6e54178664f65edaa335251fc5c6ba154"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
