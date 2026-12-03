class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5484/magpie-cli-darwin-arm64"
      sha256 "ade1572a6c58b14febee410d733d8d33447d0fdaf5ed8cc59a6b6f7fa097b908"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5484/magpie-cli-darwin-amd64"
      sha256 "0cf3dc6af6f207f72a4509d0a9854d06850d8e08a67c882a65ac062ae3f8ea2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5484/magpie-cli-linux-arm64"
      sha256 "809ead2fb1940cd5114cfb070ee8bc60ce527630ae63819c525651ae5e4cec71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5484/magpie-cli-linux-amd64"
      sha256 "62fda02cd1b8d8720321802bffe47694378cf6350d6c1c0956ea19e194506e29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
