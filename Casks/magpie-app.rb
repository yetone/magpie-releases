cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5157"
  sha256 arm:   "1ba716a14055b3fd90653a59ea1877bbd70aebc4f30534a04b88bc5a5fa0952a",
         intel: "e5d01594383ac71665f8408c6c9886d947a4ff503a7852eb0668d3c9d807c1e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
