class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6778/magpie-cli-darwin-arm64"
      sha256 "3dfc5d35f9bff1bcab689cdcf40512454ce6d63e0cc1eae52fdda62cf0bec169"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6778/magpie-cli-darwin-amd64"
      sha256 "63dacfc80d512d31c3725b235aab43f39d6058cfd71638a0e018415ea30c1e13"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6778/magpie-cli-linux-arm64"
      sha256 "9993f670aebf618d066b95305e9f1fda62d313a69ecc83f5d900741c1e21f6dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6778/magpie-cli-linux-amd64"
      sha256 "544f53843c214a65550bdddf6ecb79d239d6711bfd29922291c7c187bda40e99"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
