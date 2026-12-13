class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6357/magpie-cli-darwin-arm64"
      sha256 "189e1b2572dae068372344dfa0c9ccdc5983895f81f3348b707080574ad7e7e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6357/magpie-cli-darwin-amd64"
      sha256 "d6b508cb2e66552f8b8b939c20ca3f9aa809d863aad0661addec3a0c4eff98ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6357/magpie-cli-linux-arm64"
      sha256 "15366eea5178466059ccfbf0701fa91c0beabe3954fdf85038b7fe6b4a428759"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6357/magpie-cli-linux-amd64"
      sha256 "d71e306f0d41cf5a22edb45e0e9111b02721dc9fa456f433c5bbf57538b42bcd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
