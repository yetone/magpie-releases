class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6504/magpie-cli-darwin-arm64"
      sha256 "797246149ea37b993c4463df4651e801c177c70de3a75e7c01342518df1968c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6504/magpie-cli-darwin-amd64"
      sha256 "63d9125ecda5183ec6a16c468600fcc02e228face9375478edec233441b404f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6504/magpie-cli-linux-arm64"
      sha256 "fdbb7c90e1debc7c5cfc750f1ad24b7412eeea8abb4215e48a3ad8533c5dd294"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6504/magpie-cli-linux-amd64"
      sha256 "2ced4819629d4ae8cd4375f0955dff24d5a5b90eae2f59c3c11e04aef69e1d85"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
