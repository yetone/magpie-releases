class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6746/magpie-cli-darwin-arm64"
      sha256 "91463e5cc897854ddcdbb22a2f18d1a42f6c120d81789376581a82559f7e9564"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6746/magpie-cli-darwin-amd64"
      sha256 "1ef419b7cf51696011e110f8218642d412083755b95dd25f7401de4320e4ffca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6746/magpie-cli-linux-arm64"
      sha256 "50fb92e56ba71d7ace2eca3032c8cec9ee80a316f561768df9b9c37616cf311e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6746/magpie-cli-linux-amd64"
      sha256 "fa77721ab1d7b8407ab2a15f67b156715f66123af28c52fb836f033a406c5b6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
