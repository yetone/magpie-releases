class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6347/magpie-cli-darwin-arm64"
      sha256 "9f35d72cd4fab08d456bccaacaa61c89f5a82afc5056ad1e8422bd0f61e27d4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6347/magpie-cli-darwin-amd64"
      sha256 "1b7dfcbd5f81155ece48a69e3bffac5a779c247905adf52927b7bb731206ac11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6347/magpie-cli-linux-arm64"
      sha256 "f9e63a8d96ff576761d091081359ee81a252b94d2af8cab2443a654f584aaf1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6347/magpie-cli-linux-amd64"
      sha256 "723f6a6322629455ee8aef02946a5ac00d9eb59b9ce05fe5dfcf16283a39b163"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
