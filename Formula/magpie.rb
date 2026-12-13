class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6376/magpie-cli-darwin-arm64"
      sha256 "09066270ca4bb9f234210e179d9f3d18d8023072b92a3c02716480ee9f2eb8d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6376/magpie-cli-darwin-amd64"
      sha256 "7111561c67aa17c7bb0c4e2982b85e7bf7de8480407e7dcba7950c573b62f224"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6376/magpie-cli-linux-arm64"
      sha256 "a84a99490de0da4fe9821ad0b658259af50d351b592aae0cdd8c6d1965b2824f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6376/magpie-cli-linux-amd64"
      sha256 "94622acc1b590d1fec29562240d45751e1484268607b2b54b443847b076203c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
