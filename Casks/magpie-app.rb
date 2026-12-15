cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6586"
  sha256 arm:   "ec80e3a9579f70fd72377d1f7f96457b76a963cc805d750cf99a01916c1b4e04",
         intel: "d6fa7ad09559ede6b4b933a1e23f35b6a770b1101dc35697f800b4a503e85328"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
