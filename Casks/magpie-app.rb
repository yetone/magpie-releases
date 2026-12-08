cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5950"
  sha256 arm:   "6d45d3393f0ec9304faf6d1f14aefb8af3211c42a54164661486574c7d5b26d1",
         intel: "5d18c07fe1ca25ed1efcd0a51fa817c65e0eaa53e2cc6a3337ee075b936124a9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
