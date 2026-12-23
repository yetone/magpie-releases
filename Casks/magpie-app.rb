cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7303"
  sha256 arm:   "b4b7729eb89b26e377b8d3835e9af6fee5e5986bb471d0165a02e05875ff21b8",
         intel: "ce88c85dfc0f48cd27294e0719275d8e11330fa53b8df3c07f70cdfdae7e5d92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
