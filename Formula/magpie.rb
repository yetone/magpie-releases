class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7583/magpie-cli-darwin-arm64"
      sha256 "58594af85d63bd520d7487c85adaa39109baec8bc0cd339e649acbbd7aae9965"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7583/magpie-cli-darwin-amd64"
      sha256 "d508dd42e4616120ba444f20ed6dafb9fbbe64230820e5a8fff9dbafffcd82e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7583/magpie-cli-linux-arm64"
      sha256 "1116207d7edb801ad51a83ab28ef32e664358d1645bcbd3c26096daafc2678db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7583/magpie-cli-linux-amd64"
      sha256 "560a8d5b4f6ef47f25d2ab9df34784aeb4026a2ed30c98f1bc4f890ad85fd901"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
