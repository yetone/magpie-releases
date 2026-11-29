class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5128/magpie-cli-darwin-arm64"
      sha256 "0998201a188769a2dad4e1ad78f5cc196da6947c4a97b82a9640b24646fca1b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5128/magpie-cli-darwin-amd64"
      sha256 "8013191303308681aae69dfa9ba5d98f5dcaf4adbd1cd976105bd1f586a73259"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5128/magpie-cli-linux-arm64"
      sha256 "7ef8919e50db0431167e1dced1f8ab1c2fb52b32d46463f4f7a1c6158fa3e89d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5128/magpie-cli-linux-amd64"
      sha256 "c0ef84759c78cac2373d50931e8532783227d3f9f3d5ecd3066e31ae72507824"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
