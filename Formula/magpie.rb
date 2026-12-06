class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5832/magpie-cli-darwin-arm64"
      sha256 "169a68ef39aa6ec48e2427a83dec9ed741cb3ec9b7436283d702edc01638d118"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5832/magpie-cli-darwin-amd64"
      sha256 "11b323a5e7bb3fb6e68cdc836a5a2d2bac9ee78dff5a441b824f53112818b12c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5832/magpie-cli-linux-arm64"
      sha256 "298b3e8e2af3093df8c2ce609a453d9bc192065b4670163533b4abd67909fb91"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5832/magpie-cli-linux-amd64"
      sha256 "0a27622cbae49c514bf86494c39e2623341744457b362c401ab243dbed6e73f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
