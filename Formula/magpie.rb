class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8141/magpie-cli-darwin-arm64"
      sha256 "b3da3338900c1f15bc3703d4c3f55b15b4d63d01c967553a898ff61f32cf1358"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8141/magpie-cli-darwin-amd64"
      sha256 "c83d9d257bbfcab49ebe4a3a46f33919b1327811ad717e90ac7d4687fb9c907d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8141/magpie-cli-linux-arm64"
      sha256 "d7e8a514009c74960156fd57873b4b62f62c914c60e300f8c71caf332bf609ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8141/magpie-cli-linux-amd64"
      sha256 "9bf6a6cafba497df7450eb4ee088eaef26c1d9c2d3f5ac78cf4e05e6bd26a005"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
