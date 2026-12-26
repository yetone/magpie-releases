class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7763/magpie-cli-darwin-arm64"
      sha256 "6dfdc436c1a3d8ec5f045e003beaebbfe65198982eed1ffd3b5b8528f12b8bc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7763/magpie-cli-darwin-amd64"
      sha256 "797ed00d82850823c0ee3ea458843c7a801e0ab8178e8d9fb259fa59449b683b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7763/magpie-cli-linux-arm64"
      sha256 "bfe730c7c114369217be8a899dc123d8250527ba360b772524b3fe2548903c02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7763/magpie-cli-linux-amd64"
      sha256 "818f1b67b88d9ca65edacab0494a12d942df464c37c564523a359ac717b3f888"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
