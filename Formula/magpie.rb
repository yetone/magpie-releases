class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6180/magpie-cli-darwin-arm64"
      sha256 "fd74eb5b6a2ba1f076f40401bb0374b231697d1817331c0c4b29f6fef4cfb9af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6180/magpie-cli-darwin-amd64"
      sha256 "e86982e94d7cf219eff334403ed0c481574eb705801a1e24c666fd073e482df3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6180/magpie-cli-linux-arm64"
      sha256 "2b8b08de0ce4fc6b165f7c78090ff64c7303a339879283bb08ce2d3f9f86db41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6180/magpie-cli-linux-amd64"
      sha256 "60e4bd1d6451ab1662690a2828e660897b1c10d46be459e1c85fbd6e2d681d21"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
