class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6071/magpie-cli-darwin-arm64"
      sha256 "e7841062c1f0bc6c69df4a94640fd7e7c077c824bff4c1f77259b12f7f02c80c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6071/magpie-cli-darwin-amd64"
      sha256 "59ec90e93456d98180d0494fe1967b33e7fa85e8cf142a7a7695fca0741746a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6071/magpie-cli-linux-arm64"
      sha256 "d59d10358ded257a6f2db658571b435a7efef37d28e730120721bf858ac4c22a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6071/magpie-cli-linux-amd64"
      sha256 "5144397a6ccfe6db7a4cfd4704549085a1d7dd0e7ed0938fb80c4606310999e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
