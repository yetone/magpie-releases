cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5869"
  sha256 arm:   "59e2e315efd00f310950ae69eb61073a328e01fdaf466784d75e698b1ab229ba",
         intel: "05627d61642ea17c2d6755174368de2959a5716bc6b3b7675436e6e582538893"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
