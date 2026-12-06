class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5800/magpie-cli-darwin-arm64"
      sha256 "ef59048317c689ec3488af203372f49a5918b05c7612642b144c215030a716ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5800/magpie-cli-darwin-amd64"
      sha256 "0d35611918cb71d3f2d02ea7bec9d96c5e4212ac836db20e0d756dbadb7217b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5800/magpie-cli-linux-arm64"
      sha256 "b31aa425fa16a3a37cd760972e7126b417a8826a364a408ec2cd2bf4b1204c0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5800/magpie-cli-linux-amd64"
      sha256 "d7a3043db58fdefd942653614a09f25b26778eacbb00f618e40a8e4fedeb92a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
