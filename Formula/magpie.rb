class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5552/magpie-cli-darwin-arm64"
      sha256 "03a2d44c066ac19fc48f0a28af38b4eeb954fc87b7017f0abf1ee209ee34d5e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5552/magpie-cli-darwin-amd64"
      sha256 "a720ade28ef9e1055321e6011598a309d288e7668cbdd91250c8ba69940265df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5552/magpie-cli-linux-arm64"
      sha256 "f742501b45787dda7afe502af18990904d76701b35bf08fb2f5a9f5c6c94d9bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5552/magpie-cli-linux-amd64"
      sha256 "568996b9b0af1bc29cc85d72698b842d94b8886b3013f9d63b5a0166155036ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
