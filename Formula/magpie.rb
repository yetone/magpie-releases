class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6293/magpie-cli-darwin-arm64"
      sha256 "4d18f75abe0300130c0a131ba5dc8bd0d1650f2d6729192919eb3ec1072b06a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6293/magpie-cli-darwin-amd64"
      sha256 "69ce98b66dc884cbb3a4153e9db2eef10ceb1ee41b6ffcd5502fbb9a0e4180f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6293/magpie-cli-linux-arm64"
      sha256 "653972d63cd43c670d0b0f7d0bf61e5db7a5629a50e22bccd8e7311ed1aa1dc6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6293/magpie-cli-linux-amd64"
      sha256 "be00d1581f88aa894791a4986f0b59a353c9f4c384d01c5b28f3ed4eca75e9ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
