cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6714"
  sha256 arm:   "5c2d14ae98845e277c819185d0918409c9f321b7e74243110e3bbaca599c93b8",
         intel: "1b6f2bef7fd0288e0190f1d4be03cccc6d90d47abab451b077fd1d5fd645c5a9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
