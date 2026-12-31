class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8162/magpie-cli-darwin-arm64"
      sha256 "d7ea3aae656632798c227d1da1eba93758c5ebbe11c47886d008c0f3783ecf7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8162/magpie-cli-darwin-amd64"
      sha256 "728a18da690a354f2f7dcbffb0de575385ba5f5aea5354179888263c95e6e2b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8162/magpie-cli-linux-arm64"
      sha256 "4569e024c2d901e6c0c363233311df25ebb2863956e37da75fa9452a13de71ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8162/magpie-cli-linux-amd64"
      sha256 "b6466f57b897e1e3bac46e35eecefef7035609f30994455709297e362c69ed8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
