class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5088/magpie-cli-darwin-arm64"
      sha256 "842e5f1d8369d4470cbbf208eb17b571451cfba0987cb724722e70b441365241"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5088/magpie-cli-darwin-amd64"
      sha256 "a82ab0ab664ac697e76ea579119fec621d0a341ed66cc30cc9487bb2f69100d0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5088/magpie-cli-linux-arm64"
      sha256 "48e123a091b51f759b73f282c0b2ec77df4a1ff3fa6d8875d9e3f5506862b2b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5088/magpie-cli-linux-amd64"
      sha256 "62f7fdd846d997eff5a52c8523c9a55dceaa0722b28ef8941f3605bc6b3b4256"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
