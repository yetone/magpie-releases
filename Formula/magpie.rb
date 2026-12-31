class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8152/magpie-cli-darwin-arm64"
      sha256 "28364406aa6fa0065df9b282927b3c2afcc37c2045f525ca0ca0a780fd8b60d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8152/magpie-cli-darwin-amd64"
      sha256 "f237a5590b9aeac7f97763f44373ffb61ef8044f53606e47f38a54b9d4c5eaa1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8152/magpie-cli-linux-arm64"
      sha256 "5d89ec41ee62642ec8189befe4b0ac0b0a3cce90947e0729b44d58110fcb4130"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8152/magpie-cli-linux-amd64"
      sha256 "5e47411fd99cac07305caf505b0fa86cb3fdbff114e3eb6fcde7eb04f764a610"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
