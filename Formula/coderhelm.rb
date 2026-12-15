# The formula for the tap coderhelm/tap (the GitHub repository
# CoderHelm/homebrew-tap, file Formula/coderhelm.rb):
#
#   brew install coderhelm/tap/coderhelm && coderhelm setup
#
# Written from this template by scripts/runner/homebrew_formula.sh, which
# takes each sha256 from a runner release's SHA256SUMS after checking its
# signature. Do not edit the generated file by hand.
class Coderhelm < Formula # brand-spelling: allow (Homebrew names the class from the file)
  desc "Runs your CoderHelm tickets on this machine with your own Claude Code"
  homepage "https://coderhelm.com"
  version "0.1.0"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.0/coderhelm-macos-arm64.tar.gz"
      sha256 "101f4715cb03245c8d9fe2fd09da4fb387de7ed96826c3ac31bd63d4e9cabbd1"
    end
    on_intel do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.0/coderhelm-macos-x86_64.tar.gz"
      sha256 "7a8714d7f7e80959443310e6827564c6126dc2b407f6102be9b9393be97c4c90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.0/coderhelm-linux-aarch64.tar.gz"
      sha256 "b7f2b43826477aff41a62ceb57b5958f59aa357ee98c013b46d9b28157e8a39a"
    end
    on_intel do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.0/coderhelm-linux-x86_64.tar.gz"
      sha256 "c0722a29cf06cd3ae59eb8f8965719e18210eeaf4b2cc437bab8ea9ac35f00bc"
    end
  end

  def install
    bin.install "coderhelm"
  end

  def caveats
    <<~TEXT
      Connect this machine to CoderHelm:
        coderhelm setup
      For a self-hosted CoderHelm:
        coderhelm setup --server https://<your CoderHelm address>
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coderhelm --version")
  end
end
