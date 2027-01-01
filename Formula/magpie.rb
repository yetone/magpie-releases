class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8210/magpie-cli-darwin-arm64"
      sha256 "751c2287b60ce60a9211224b0848d968fd959fc35d6a221d6b0e5fa4487245bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8210/magpie-cli-darwin-amd64"
      sha256 "87adca3d26bc25f5f04c3716d7d361aeb1e80d8007b112d29d908bbfccaed578"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8210/magpie-cli-linux-arm64"
      sha256 "d69d40742550d32984bd20d889caaedea6f72baea301bf8849387038500a2a94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8210/magpie-cli-linux-amd64"
      sha256 "8341165790bfe54c546b9e25542008dbdf90d992bb545fa09e5309db4422fb31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
