cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6602"
  sha256 arm:   "9bee94acb00aa41642c88423d2954a9769b3eff56f1cbabe77350f45d7dabed5",
         intel: "3a1ad474680bdb8f63fa579ea9d57e715f8bf6cd5471b83934f53dcf5879f873"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
