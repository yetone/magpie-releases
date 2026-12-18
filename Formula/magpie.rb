class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6699/magpie-cli-darwin-arm64"
      sha256 "5f426a623c2a7dd921120e54733853013a03e721a72cb44000bba9565a7b38a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6699/magpie-cli-darwin-amd64"
      sha256 "2efa883fd71b862e9a4c44d60b69bee31bf9603fb090335269792b14b33b6c60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6699/magpie-cli-linux-arm64"
      sha256 "90eb51830eb39f25dc25a765ea11a13984bcac18130ff17511c742a9a1d53b99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6699/magpie-cli-linux-amd64"
      sha256 "b8a8ab59f16f0ef7049fa15aa24e9628f48fa370ec3dea146e8323d20701cbe6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
