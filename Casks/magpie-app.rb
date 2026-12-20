cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6886"
  sha256 arm:   "464f097b6517bc08c34d62ed7ce982246619e28dae4030674346b3b7fef8af6e",
         intel: "f798f00cd376e3d7f282304e21ff6c07cb154fc37966ece47a25b7f5e786d541"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
