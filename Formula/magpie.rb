class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7929/magpie-cli-darwin-arm64"
      sha256 "8e7d79901956fbdb00b139015db12bfafa486fcc5da36f0881b54ae3fa42e584"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7929/magpie-cli-darwin-amd64"
      sha256 "1178eaa306f46c2fc10aaab0c2e304d3f23d2beb653c4326d573d6424432f428"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7929/magpie-cli-linux-arm64"
      sha256 "051429d2684e73497e4895fbe60ade5741d3f208498cd3be2a33c895a324caf0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7929/magpie-cli-linux-amd64"
      sha256 "0ea5aad0dc30209addbf447c57f699244917ec5a049bce6b9be17c2f92b60a01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
