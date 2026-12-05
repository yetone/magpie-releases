class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5772/magpie-cli-darwin-arm64"
      sha256 "0b4dad19a5028ff4c2ac7bef54511d0d46806f1a8e95afbd21d3a464e4ff2471"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5772/magpie-cli-darwin-amd64"
      sha256 "987ff7a6dc9e1f627fa885a98dd0aebb956360dc57a4f003dd7733c120d95924"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5772/magpie-cli-linux-arm64"
      sha256 "a11e62b42a6c7b6a4cebcd0cbb0a1f7840db8013835b32da27d6b11f6154535b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5772/magpie-cli-linux-amd64"
      sha256 "67b01b237331f2880c34c7661693f3ddfc55e6c427b6686db570b7ea8894a2ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
