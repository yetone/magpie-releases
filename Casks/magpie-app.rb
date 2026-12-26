cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7718"
  sha256 arm:   "424a93a765d1f9143419cff282d3b8e3a5a41cd93edb66c3d9be8835c413cc69",
         intel: "31f89c37896c90387ce85a9bf1907e7925c4f1738fd598865913bf0299a569ee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
