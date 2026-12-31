cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8161"
  sha256 arm:   "13ada39258ad102fd5ed4c3dd722bfc7d668d9eb4c429bb6335004e844823cca",
         intel: "abcf24917caca9b93475080e0b45ab6286279533c7d280609808380c9b991366"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
