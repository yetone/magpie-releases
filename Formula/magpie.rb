class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6571/magpie-cli-darwin-arm64"
      sha256 "448dcd60286ffad4a2b6c66f201a16e5470b881e6b9d614504f6b60ea702fc44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6571/magpie-cli-darwin-amd64"
      sha256 "e9f888efd13cba0723d0b268848dcb183a900b539527c81167f24bc76bcc16ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6571/magpie-cli-linux-arm64"
      sha256 "954af8690e60bc22687a9f7c5bb886b1ede93a32d450aed996cfffb4e6dafb6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6571/magpie-cli-linux-amd64"
      sha256 "8493c9f4f1b3b196d73de5da53dd433ffe975ec90a45a67286df3d51a8bc0c56"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
