class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5155/magpie-cli-darwin-arm64"
      sha256 "c7e5312b41acc7e1919feae6b4952c553cf40a8db98178a83e8ea8af5b392339"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5155/magpie-cli-darwin-amd64"
      sha256 "ece04d055d53cd180bb3c04f6295906380193843e9d03eea7c687a1300ec5217"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5155/magpie-cli-linux-arm64"
      sha256 "27490325f04b9ba54c19f3820efc5615b4e17f4e324d89ce1f0a9f90270ed509"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5155/magpie-cli-linux-amd64"
      sha256 "878d246bfd109f2f7278ba8a06cc3852e961761c84574c57b78387a7ded669a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
