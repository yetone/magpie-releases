cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7113"
  sha256 arm:   "782badca31bc6124368c26b4d558c1ab824eadc121a6f9ac55e7a8d1f2e2d1ef",
         intel: "ebe4444420cf864a68d2d01341ab4bad83c7c4894f93dca99bb25a5d93435111"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
