class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6663/magpie-cli-darwin-arm64"
      sha256 "b9fc891d58a0613e9d8e428266ef66da7770d51e0e7a379863197c5a249760da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6663/magpie-cli-darwin-amd64"
      sha256 "004a38e6e16111bf3a3dfba942e361599197eb0384dcdc403f3a7e8c214df9d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6663/magpie-cli-linux-arm64"
      sha256 "9a0cb64901ff7d8e28b1480494e956023298c58b6c246c8d713ebd6229447ad9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6663/magpie-cli-linux-amd64"
      sha256 "fa2e14fdb2af8189fb71aa8ceac33ad94d5628da9e5ec1d76f48f23dba696bea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
