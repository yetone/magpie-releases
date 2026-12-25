cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7644"
  sha256 arm:   "14ac6a7f748192ef4889f9e5e394a0d6a54186f7b11eb721ddce64afac9c3813",
         intel: "95d6458994c82ccf6cc2c6605eeee9d29808048d01904acb51230c727256c2ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
