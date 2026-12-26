cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7755"
  sha256 arm:   "4deaa8f8e0812f4c6d11aa32bb754ec7eb6297303467b17c34e8e915a22bc259",
         intel: "0d18c1606f3130befe9385d82de2098d2d9621468d6a676b70c8f9dab57ec4c9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
