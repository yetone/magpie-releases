cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6165"
  sha256 arm:   "963cf64b91669feca877d2df7fefacc8318333d0a0325e4cb16e5ee1ddfd8a8f",
         intel: "0441a2d128c798584371e2dd32842773a20cbfaf889fbae159e1b043d51e5959"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
