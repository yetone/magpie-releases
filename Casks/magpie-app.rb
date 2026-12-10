cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6150"
  sha256 arm:   "57499aca7fdf6637c6395ddb4bc033ea23e5fd7bc41a6b5184a1be244f2007b9",
         intel: "dc6855313668175c3771841faa8f09ce088cdfd30ecd9b0d862a31822eed20a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
