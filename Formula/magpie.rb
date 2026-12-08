class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5961/magpie-cli-darwin-arm64"
      sha256 "9c9dace2a6d50de9d29baabf3314196eb738aae2fb4275011f8ba68fac88198f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5961/magpie-cli-darwin-amd64"
      sha256 "f24c6d4e466016dc317cf44366d24c9c0ec09be24ad940880715e59c24ab8d34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5961/magpie-cli-linux-arm64"
      sha256 "62c5a9b320ba13f365c495be88c6c7034aa0d270554fdb8c76f0a0ddcaa6a831"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5961/magpie-cli-linux-amd64"
      sha256 "16c66946e49a8054c2b8462b08d6f1c7d55899a446b2ab28d6457a4536288fd2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
