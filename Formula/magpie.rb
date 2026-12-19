class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6754/magpie-cli-darwin-arm64"
      sha256 "a3e1ca0e4680a484f1e647a9faf5099460488dcee5de83bd01b57dac7b2393e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6754/magpie-cli-darwin-amd64"
      sha256 "72e4cfd911c8f7ea608c0398849be9e3ffc126fda698564ee0a6fef9f3dfd679"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6754/magpie-cli-linux-arm64"
      sha256 "0c44f035de982412279d1c5246d8d0f4e7224a076f7deebaac7032cd3aed7098"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6754/magpie-cli-linux-amd64"
      sha256 "cfc91d99e6007336d2589f5d37bf44e51f1da377ce88ae3ed102560a28f6af23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
