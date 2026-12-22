class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7047/magpie-cli-darwin-arm64"
      sha256 "953309ca6e67af5e32b389398777eafd7ddaf0411024d54ed7aecd53a9d25d60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7047/magpie-cli-darwin-amd64"
      sha256 "f7fde0df791a31b218101039cf0b6c5265c2f0a1ca0127d03ad9fa33403cf84f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7047/magpie-cli-linux-arm64"
      sha256 "83bbc55657af865130fdcab933113e6a1bfc1ff171c245a256e330cecd418e65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7047/magpie-cli-linux-amd64"
      sha256 "b8dfe7c02ac1a964eac44fbf5ce0fce09957abfeee2ded18d91c9071ebec00ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
