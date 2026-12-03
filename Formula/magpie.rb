class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5551/magpie-cli-darwin-arm64"
      sha256 "3ccb3c5fbb1e9f90ab54f994a8353bd67996fe5c76f3a41184fe10c398c25de8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5551/magpie-cli-darwin-amd64"
      sha256 "9f6716d339db2dcfbf588ee347b3106d994e49d4904f60a765ef35a42772452e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5551/magpie-cli-linux-arm64"
      sha256 "c3325abbcd528fb7f0f200ec2671fd9aac1cccbf383ee0d301c454d848227c3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5551/magpie-cli-linux-amd64"
      sha256 "bc4dd5734ab4777ee1722b636fff8fe4c3a9f6f26bb00ba520075a6aa4166a9a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
