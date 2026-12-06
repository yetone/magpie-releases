class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5852/magpie-cli-darwin-arm64"
      sha256 "8530eea7d706dd81eb9813cdc7613c1e593a60b93928cb54f83235b669748914"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5852/magpie-cli-darwin-amd64"
      sha256 "c29c202222da0e72ffe1b14eb2d84e1e60f960591e232be7242907b7eefa9172"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5852/magpie-cli-linux-arm64"
      sha256 "12eec5158c1690f9be5db0fccdab9f7847b9f3d4b75dc69e29902b897fb66282"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5852/magpie-cli-linux-amd64"
      sha256 "1348d5df801027162be7004ef74da80b45fe90356579ce551e7d175a85b1461f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
