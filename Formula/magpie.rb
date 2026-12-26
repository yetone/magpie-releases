class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7726/magpie-cli-darwin-arm64"
      sha256 "7397179466b3d875803a0b1dbc45c68c5e6daae661ca4de10cc8a456bade7043"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7726/magpie-cli-darwin-amd64"
      sha256 "35a088d094c0eaa1ab3ff35a778b78c1b5a718a2bdb415a2045130365164399a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7726/magpie-cli-linux-arm64"
      sha256 "2d8a3cdd736085dba747e0e2b593553249d7a5e7b9a81dedb3ace316be81814e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7726/magpie-cli-linux-amd64"
      sha256 "3fe6412297b67d4f71d40b6a2342f974cbd3a55dd98b3480332747ef12482bda"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
