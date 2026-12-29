class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7957/magpie-cli-darwin-arm64"
      sha256 "d556bc9cbc686efeb56c803f0e4d737f777ac5310668e01cd3dcd71c56adf0e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7957/magpie-cli-darwin-amd64"
      sha256 "f1f0a4c24ce8e3c56bc7edfd2973df8b9f94dd995ed56f55a71c476d01579554"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7957/magpie-cli-linux-arm64"
      sha256 "6426edfb4413d9b25f65e41f08e1f13bec3f643e7d5a971f2362a8448e53b76d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7957/magpie-cli-linux-amd64"
      sha256 "708cc3b26af373e1bfb77777609f64f727f6a556b98897ef2772521ec8262ffc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
