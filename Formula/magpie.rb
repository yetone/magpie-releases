class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8284/magpie-cli-darwin-arm64"
      sha256 "6fb7c84d0e0916f3b92c2ac968be7c68f7f9bc94534ac609a4a4509aca111b99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8284/magpie-cli-darwin-amd64"
      sha256 "3beb43d8ad281992e75cbf909b69f2c2798d95554175a26725cd1bc27b7dac1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8284/magpie-cli-linux-arm64"
      sha256 "1ddfcf71fcbd131b26e8c3589d14c2369dd77c98a37648457c7a649e8e93d541"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8284/magpie-cli-linux-amd64"
      sha256 "c4e7afb45cc915fd99655f50929a74aa9c11877dadca2576a58ae418857885d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
