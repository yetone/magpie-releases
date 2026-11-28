class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5057/magpie-cli-darwin-arm64"
      sha256 "100608086c237f5027f6ddc72b84db74f0232500270a062e996db94bf79d0e49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5057/magpie-cli-darwin-amd64"
      sha256 "99c45f8743a4f86d757cbf812c14237c0681ab16610703440c4ecce1752acdc8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5057/magpie-cli-linux-arm64"
      sha256 "32418915ee4c902ac0c14948ebf8484d0cd72d8c53bd9c7c938bd2d0212f7850"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5057/magpie-cli-linux-amd64"
      sha256 "724460c7ca318a321b0344bb76e8896a0ccc8424530dd081c9aba060e2f0fdda"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
