class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5713/magpie-cli-darwin-arm64"
      sha256 "a2ac8c94b68375dff28711ad2d044c66978e777fc4b1496707ac82cedf7bc283"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5713/magpie-cli-darwin-amd64"
      sha256 "6a92d8a01b6a4fbe21b5f3d6363a5dd856fb26034fdd259967ae8d41c4d9ef0a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5713/magpie-cli-linux-arm64"
      sha256 "ddbb7967a8f94ab45fdf10fe1a371a283d741c6cac0424863a73f01ee5a07b14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5713/magpie-cli-linux-amd64"
      sha256 "fc3afb8be7b9827822046f56ef057122b8825575f8b1b0646407b4e72dad4fd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
