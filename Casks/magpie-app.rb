cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5078"
  sha256 arm:   "b36dbd341a745f965a30b782a32b63b4be8b98556c2d46a39310a216b150b353",
         intel: "d660bfe64648530576c30861f508d42eaca3cead95a42e42cb89e3066ebb00ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
