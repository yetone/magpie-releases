class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5109/magpie-cli-darwin-arm64"
      sha256 "9b706ab14cf3901d1433a182bdf04db4648a11893a824735b618080cfabc451f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5109/magpie-cli-darwin-amd64"
      sha256 "b93124ede15b77138b2396a55b714f6124e7c698e72dc4e6aedd4181ddb861c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5109/magpie-cli-linux-arm64"
      sha256 "1fb2529c0ad0b6e12ca059e7ee38615f7a37ffb1c41ddd730844ae31a1a1a4f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5109/magpie-cli-linux-amd64"
      sha256 "b2cd33b9d7b746d4d771fc768f31184ee29010ba9cef94b847aadd6a6f22d6b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
