class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5972/magpie-cli-darwin-arm64"
      sha256 "7966b98bb0022193733807b18662489b86812dd66e09c245656e9ca136cc5c2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5972/magpie-cli-darwin-amd64"
      sha256 "c5e430d3274a48c5a1b92afdce6cc1f15efd6f7fc9dfad16717f89910496ffcd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5972/magpie-cli-linux-arm64"
      sha256 "5ecc094169990ad6c7e59dacc958e5f45a10d9a8600747626e87fb84f223f3fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5972/magpie-cli-linux-amd64"
      sha256 "2d4ce0ef59d689cf01a8d85c4f74b41a1d673351c3d60a428c978fad4f080cbf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
