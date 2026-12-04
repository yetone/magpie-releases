class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5575/magpie-cli-darwin-arm64"
      sha256 "c84965f2b5bff461f8d503d5b997fe68b4137689c02477a691f46f667c428bf6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5575/magpie-cli-darwin-amd64"
      sha256 "023b41cb0dcd45e9471e0c2b913a742c4124a6660308ed4b38a5e1706c9c2a79"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5575/magpie-cli-linux-arm64"
      sha256 "fc43dc2cd8875fa852efeea7cab7fbac8b9f8f797e40d9516c94cd515da0563d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5575/magpie-cli-linux-amd64"
      sha256 "78ffdb7be3a133dd380c0ba03991f5bc0063694356ebd970bf5f141f53d06147"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
