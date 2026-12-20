class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6898/magpie-cli-darwin-arm64"
      sha256 "a9e1526d0068134f34f4eeeaeb9e3e4f98a2f23ab93a0f2920e3417f63d9c801"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6898/magpie-cli-darwin-amd64"
      sha256 "7f13d2575b2fabf4cc9da1722f08912704b152ea2cb84ae896d3cef2509a4f5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6898/magpie-cli-linux-arm64"
      sha256 "113e91ae1a06e28abda2dc31331281f35b45cd00d5f567309242c273210cd45e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6898/magpie-cli-linux-amd64"
      sha256 "f6cbbb66745ec58df92bc4944d4f9b77c635fece2cdd9ce10f0d8e23cad25ad3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
