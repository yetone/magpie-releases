class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8127/magpie-cli-darwin-arm64"
      sha256 "c5eeedb88c699c00e21db71e98186ad31788ac8d56ec4594feebe5007880ac10"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8127/magpie-cli-darwin-amd64"
      sha256 "d38bb1b86ffa81875253f250933fd6a72446d033065761bdedb6cbd1a55976b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8127/magpie-cli-linux-arm64"
      sha256 "84dcbb5147367a5ae1cc410080ee6be7af2f241b2cd1d17f0abdf8f59ed1ba05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8127/magpie-cli-linux-amd64"
      sha256 "bdf49ec83598586c0906ddae132f8da6cb1d087a94ce8e7dc6383681fae9d1c8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
