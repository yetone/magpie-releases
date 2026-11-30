class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5180/magpie-cli-darwin-arm64"
      sha256 "372fe08977f2d8bf92b4ee63e550fb80d4bc9a50d515c0b5c0b81f00fd448b19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5180/magpie-cli-darwin-amd64"
      sha256 "4a07603040bc95c23326efa173116ebb9a40847f6b9f4ed8f5f745b280c28f11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5180/magpie-cli-linux-arm64"
      sha256 "8d876d94fefea5cd19a517e470d5cb4e2674525f4cbc236ba41510f7a7857566"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5180/magpie-cli-linux-amd64"
      sha256 "2892ad2336164621bb98600fd01c09f7ecde9fe15f3bc9453c3e92145911a75f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
