cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7726"
  sha256 arm:   "0ef21f9a3054008ec7cd54c38c249e416405dc51e7981b33a5d8d9e5e838f265",
         intel: "92f3b1cf01aaa02d28bf8943aa3659b50cc693e5555b67c00c67dca740ddcc22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
