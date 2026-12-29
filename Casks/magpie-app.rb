cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8007"
  sha256 arm:   "a47ba2a8c76214e7881abcd450d7e117c4a991ff4f44f45334e9e9b55661c13c",
         intel: "db047c8a864280866cf46e201577f474e4876c69c690dda12695d7f874e474cf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
