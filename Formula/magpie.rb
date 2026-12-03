class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5488/magpie-cli-darwin-arm64"
      sha256 "cdbdf64abf7e803708ab4d62d647b9d6615d11744af970ebfdf082c40d62704e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5488/magpie-cli-darwin-amd64"
      sha256 "d9f1d80a8d33c7afb29ecf2e8c38b3f218581f3f8e5172629ef5608d5a074858"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5488/magpie-cli-linux-arm64"
      sha256 "8963328e2d6cfef9b1417a22411f9097781cdd9b17752288445a077ab01df026"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5488/magpie-cli-linux-amd64"
      sha256 "20370b5e7b721273ff394feb0c0ba05b75072f74a84b2b93d48bfec2b2c12538"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
