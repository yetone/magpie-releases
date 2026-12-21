class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7003/magpie-cli-darwin-arm64"
      sha256 "971b98347448f4f67e843606dc0212603504e3fd2d9e11e4a08f785a0ed88fc1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7003/magpie-cli-darwin-amd64"
      sha256 "3ec259c6efb5edef0aeeef391bf9e8554a360fd46966a006c84a0b44b94f04a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7003/magpie-cli-linux-arm64"
      sha256 "0a4c704a2961209e6173a21096915dba3aed0867b7f503f8a2c1b9a0ac70e5e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7003/magpie-cli-linux-amd64"
      sha256 "db17ca07ff7e70a49f0c59fac151415fda6579a58afe5e0cef38657b3ea86ec3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
