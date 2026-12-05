cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5716"
  sha256 arm:   "4da38ee9c09386e0c73c78a51dd2594396e646d04dc45182b93aa570bad9b7e4",
         intel: "863ae9853baa6104bb056d31085a29649ba540388e43e84bbe9c559dde6b4ee4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
