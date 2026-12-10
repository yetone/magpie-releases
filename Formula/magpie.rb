class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6068/magpie-cli-darwin-arm64"
      sha256 "f4ed40dac3d3f32c1bf2899b05fea99f282b9322bb6edec7282882f51617e201"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6068/magpie-cli-darwin-amd64"
      sha256 "4498aeee72cd8cb7039bfa2502fcebf2757ad87f914c345896a0e971441de44b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6068/magpie-cli-linux-arm64"
      sha256 "47e0579f02acb2f8d6f8f3068c825fc9b71a661aeeea0192c0aac91bde0899c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6068/magpie-cli-linux-amd64"
      sha256 "b2b6f3ebdd9f56a5c0aa60ec528cbb6ed4d299bc4af901aca023d6bf6a2a80dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
