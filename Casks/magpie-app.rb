cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5247"
  sha256 arm:   "b0cabd3c96fb461f4edaa7e6de82a5940dd377558627c33c27333a01e68500bc",
         intel: "37b464bad22422ac153a32acc404f5df8576cfd4ce47045ddd4863e0f9d18197"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
