cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7649"
  sha256 arm:   "11a96c18b959973fd186c12ebe774f503c928e1f60dcd6ebd5024e5fd1dfabd0",
         intel: "6e5662a9ce0427086bc49a11f7251cb430c908e65b870905232d60ba312e9d23"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
