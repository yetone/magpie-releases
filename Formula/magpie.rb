class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7118/magpie-cli-darwin-arm64"
      sha256 "b6ac38d9dae065b9a532a15de81b2af026bd6d34c9924af22f3ca68f10da693d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7118/magpie-cli-darwin-amd64"
      sha256 "67374817b233a2cbb3bad71082ec73416ad2ea9128fd6227b572819289bbc0d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7118/magpie-cli-linux-arm64"
      sha256 "c401840218d21f0eeb28cb4bd6023d04915cd776b2860a7217fc5317c0a62156"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7118/magpie-cli-linux-amd64"
      sha256 "c7d2214e8d561ae684d0a97d5652d5f93af066abf4981d0d046364d3716e89fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
