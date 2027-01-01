class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8204/magpie-cli-darwin-arm64"
      sha256 "961fe52715318d72ab7770b3633eae8598545f498820a066bee5203bc77a41fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8204/magpie-cli-darwin-amd64"
      sha256 "006805d1f66c0c5381c38b24334db6a6b8d4b4bb3a7a06584ca8ed79db4dfc5c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8204/magpie-cli-linux-arm64"
      sha256 "53e907b6cf223feeb681eb1016d8b9baf6bfb4762c3572c05958b41fc116082f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8204/magpie-cli-linux-amd64"
      sha256 "26a551ae17ba758f1669bca12338089258560ec06ac59e4ddf76ad72a0b8ed07"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
