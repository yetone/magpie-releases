class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6397/magpie-cli-darwin-arm64"
      sha256 "2dad53268a28266751c127382f70d66151472b9ceeec3d09cad6bf1938e212b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6397/magpie-cli-darwin-amd64"
      sha256 "4ad45ed0a107346ed10f6f08ee8b87fbccf81d882900d15ea7029bce4eb4612d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6397/magpie-cli-linux-arm64"
      sha256 "91591c98149fa158e8a7b1f72938221345ecb452bbd014481f633f6fbfee6901"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6397/magpie-cli-linux-amd64"
      sha256 "c5e3716b7d7dcb6be431992ce81f6405c4ffd25885fa64965d9e82a83d30cc8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
