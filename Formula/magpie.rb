class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7985/magpie-cli-darwin-arm64"
      sha256 "0264bfa37f4fe2525ddc71f772428f328d7b19afa10d47876306752c649773f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7985/magpie-cli-darwin-amd64"
      sha256 "c8be111207fa04fdafc3497b1dec816cf2482273555d08efee0126893565b570"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7985/magpie-cli-linux-arm64"
      sha256 "c524e3e0d95588540738d09196422f0ab9f5b293843d39626f444810cc470c7e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7985/magpie-cli-linux-amd64"
      sha256 "4c6467d1862c935c3c744da97e22efbce4395852ab2614cc5dcd3b3382aed402"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
