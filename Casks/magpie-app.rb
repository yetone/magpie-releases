cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5641"
  sha256 arm:   "425dcd264d38b5546571b24d0dc353fa3bd7195b1fbbd8bfb81b603d509b7e5c",
         intel: "3318ec1b6895309ebb38c78f350d4afba7526a7771e46d90df1e3f2078fe12f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
