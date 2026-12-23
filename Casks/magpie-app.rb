cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7231"
  sha256 arm:   "857f24d6bf38357989234b74231dbb5437fb52f3e0abb7f8a4da37f50302ddc9",
         intel: "659a33c7425cce72f27a4efd97c2bdd3009e34889e751d03a752364db18f7a41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
