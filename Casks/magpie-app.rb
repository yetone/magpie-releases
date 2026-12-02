cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5342"
  sha256 arm:   "6ddd003432b92a806155b51e9ab823e2f7a4a99988f50bedff6ee5440c99c922",
         intel: "8f7cc1e8e0aaba84c3c3ea593bed94febd8afa9a15c7c92759fe5221c18ac1b0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
