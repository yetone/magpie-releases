class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6490/magpie-cli-darwin-arm64"
      sha256 "8d62bb56beda640e777aa3dfdd18b4bc14b75ceb951a038e4c64531efb009e62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6490/magpie-cli-darwin-amd64"
      sha256 "3629718b95649ef1e57862b99acc1825193f4c84d5e2bda08760ca8c473d16d5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6490/magpie-cli-linux-arm64"
      sha256 "509c61cfb7c5066ece8b6ed580e6ca08850705910255640972a5592950a9244f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6490/magpie-cli-linux-amd64"
      sha256 "c5aeeea44090a96741412f1979cceefba37aeab9f9de6a92dc7f45627687f0b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
