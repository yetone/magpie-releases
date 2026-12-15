cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6597"
  sha256 arm:   "d238a885ed8c7ba4192412c96a476e1c764ed7bfadf78be32b02a7b0a19ba7b2",
         intel: "ba3c0582d4088c6f34abc9a53eee562158ceb373dd04325160ca1924c8f25c31"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
