cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7850"
  sha256 arm:   "75b6a8d1adaa9ddb4d9d786184cae231a8fa824fca6fb6eec33e20ba7a14dc55",
         intel: "c39410dc80090266bb62814d286bf6c2003838bf72377d6bff724f1c44a16d41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
