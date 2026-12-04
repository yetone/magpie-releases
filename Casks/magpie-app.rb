cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5643"
  sha256 arm:   "bb5ccc383d487932f52738ffd03a5c0dd4e472cf3f9d15085f55f36b66e8934c",
         intel: "c1e25364d2c913b4b1bed9e1635e4a716979915a81c68894723cb88b28f54fd9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
