class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6727/magpie-cli-darwin-arm64"
      sha256 "f4b5cc12c85f1cfaf8fe93aa34d5eb73875d07692b6c489e50f657e19354887d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6727/magpie-cli-darwin-amd64"
      sha256 "19063120136e44a0d48eb950395b39636ae285890b534b1e33992f5d9921081d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6727/magpie-cli-linux-arm64"
      sha256 "2a5d135fe1cbda871d8a9e57932548fe3d9bf216b7aa7bb1852bb3e7c7e05d5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6727/magpie-cli-linux-amd64"
      sha256 "1af5b1f1c9129f22605515cbd0703232875344b4ba1ce755dc1bbc12f730b421"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
