class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6147/magpie-cli-darwin-arm64"
      sha256 "3a41afa8009fec8960921226bcfa7375e5316e53db3858cee728e9d7d3500abf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6147/magpie-cli-darwin-amd64"
      sha256 "31254b42d9ba38cc3be3f268df0532bf3a886a37edb030daa8c5a95e9deab031"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6147/magpie-cli-linux-arm64"
      sha256 "54dbebffe8ca72905f08e9243b3c88aa0c7093bd8a7477cca06fda1c6f7b858e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6147/magpie-cli-linux-amd64"
      sha256 "c737c79734b4febde63459da09ffd8f978ac2892c494079fecb75e4dfcc28d6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
