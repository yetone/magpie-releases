class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6273/magpie-cli-darwin-arm64"
      sha256 "8aa6a27840a7a5adf54dd66dee5923b84d16502301a322a9d842e5531495a19a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6273/magpie-cli-darwin-amd64"
      sha256 "3da508b7ff9ef10ca26bb878666020c4ec37232a3ce71c83e556d1720b121ddc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6273/magpie-cli-linux-arm64"
      sha256 "e1b1f9e266f8d444253600a034eb11a69e42f4d939c88468be01b3a46b4089eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6273/magpie-cli-linux-amd64"
      sha256 "486c09062e20e6f2d8c6cc149237f8373825fee41528405e627cb354f518547c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
