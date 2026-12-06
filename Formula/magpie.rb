class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5813/magpie-cli-darwin-arm64"
      sha256 "57bb3d588b98eb2065e2511a48c7c47c4ee2898886930eaaf993934da928d647"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5813/magpie-cli-darwin-amd64"
      sha256 "282a9e08c4d7a7a7d0a3935a9223c962609b41a75a6cb7b59dd444f3ef895d01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5813/magpie-cli-linux-arm64"
      sha256 "cac1628df04f1160140242dd9bf07271ed5d8b2d569211efe0f54a2e5af2156e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5813/magpie-cli-linux-amd64"
      sha256 "f172931a70b8657404ec1a64c2361ff92c5ff34c550ddb8d6ed0cf572e6a7a29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
