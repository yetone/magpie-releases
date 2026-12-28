cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7908"
  sha256 arm:   "bad578edbb68de15cdb748fc2720829836982bc9602515d9b67d62b1d401c057",
         intel: "80145a10355b12cff28609bdac6a045e4736d303a61b5cbba47fecec185011b5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
