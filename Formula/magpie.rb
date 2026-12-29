class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7963/magpie-cli-darwin-arm64"
      sha256 "c54e3ab3ec2e295bd0ce16c2a7ad7fe112d0ce934032c5baa476c42e9fc4129d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7963/magpie-cli-darwin-amd64"
      sha256 "54509dd960634aec33aa96548e9307c99c31a2fb5f8ae21b928fa661d551fd14"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7963/magpie-cli-linux-arm64"
      sha256 "d5d73f60a6584213a5a1700b137b1e55b9329ec99a814fc349232e8421b078c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7963/magpie-cli-linux-amd64"
      sha256 "61efd01fd60b5d5d630fe9e276edeb78cdeb3dd3889cf5f41e38d0e95ef1c740"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
