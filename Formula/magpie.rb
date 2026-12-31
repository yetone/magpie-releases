class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8164/magpie-cli-darwin-arm64"
      sha256 "a5f027f2a4884f76a004ac0183e0830acba6c2ba1d853c1ac40d30805b680675"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8164/magpie-cli-darwin-amd64"
      sha256 "5881e872809fa9e38b3df1b2d7c5cefcf28a15b0a5db367027fa12d14fc641e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8164/magpie-cli-linux-arm64"
      sha256 "5eb3825c4e3340556285faa35407f20e19c4320c2eb671ed4497c08149e0fd92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8164/magpie-cli-linux-amd64"
      sha256 "e1ee3aeddcbb05af085cd435befcf202e2d97208d26d9f680a85540aa38afc98"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
