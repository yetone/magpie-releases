class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5195/magpie-cli-darwin-arm64"
      sha256 "920911ba8c20644e82d9045746160276a86228719892936f96df560e88a8abe7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5195/magpie-cli-darwin-amd64"
      sha256 "4a18681fef1284cd1f4ff8506d931af8628bd44eb1295059d48500134c8355b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5195/magpie-cli-linux-arm64"
      sha256 "8e7b6ec882e9a6f0343b6275a84b7b500abec4ccce9b8e146a0b24ed7ba91155"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5195/magpie-cli-linux-amd64"
      sha256 "930177025ca730088009d3d7ca05fd20b2f6f1806782d2b999052042044b808d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
