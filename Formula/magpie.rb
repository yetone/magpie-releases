class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7761/magpie-cli-darwin-arm64"
      sha256 "59d0589256595485b0b4383ba98d9230fc3c475db141ccafc5206d1ba9f85da5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7761/magpie-cli-darwin-amd64"
      sha256 "dee64cb2839dc96e6d7241b55e665e08f4a4b620cb6d8f6191f796f97f5d61f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7761/magpie-cli-linux-arm64"
      sha256 "20fb3321ddfdd7ebea69e8e4f344d7264d0494a3460cb6d44ddca5037f7ccc09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7761/magpie-cli-linux-amd64"
      sha256 "1af1114dbe37fcd56f4feea213d7db5e441d2ff563b647324ec91bd83d6eb402"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
