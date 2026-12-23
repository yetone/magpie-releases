class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7156/magpie-cli-darwin-arm64"
      sha256 "63d5d8da39719f0a311c5c359c487f23490e8bbab153601f37ddf1e8394fb9c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7156/magpie-cli-darwin-amd64"
      sha256 "d5db75c7dda9e032094c329d0b156c78b5bf17f6c54e07f9a8388b64930473ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7156/magpie-cli-linux-arm64"
      sha256 "983d937e2066b5ad63325d4d2b6dd31483cddccf25bb3a3cacbe83e019d27f40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7156/magpie-cli-linux-amd64"
      sha256 "e17ec0f475c371cad36f5c563a694cecbe6610f9685f5cc672bcb197f5863822"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
