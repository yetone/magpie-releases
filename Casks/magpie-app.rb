cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5619"
  sha256 arm:   "d186a933bc3e2265217166958a2010624e10b6b2cd6aab64f8f26db27a7f5959",
         intel: "a5979391c7e77378f346932176257a85d42e1dd03c5dbfa75637ee08f5afd107"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
