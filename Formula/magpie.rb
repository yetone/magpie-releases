class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7908/magpie-cli-darwin-arm64"
      sha256 "cca91f756bcd355c72adab40e92a3896aa09ae0512b980839a4f3744b4594c18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7908/magpie-cli-darwin-amd64"
      sha256 "7736b6a3f045a7090104cbf2351eced298c1b07ecb773c036fbfd06f71686873"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7908/magpie-cli-linux-arm64"
      sha256 "3910c334906aabd5aaf5f795b689adc782a0bcdb8e8b8b6ea82486ddb92ff8de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7908/magpie-cli-linux-amd64"
      sha256 "bb7fc411d0ae2b389c23861b30c186aecb4f2d5979e6b9a94fe2059c96d59492"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
