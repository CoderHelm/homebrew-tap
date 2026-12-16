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
  version "0.1.2"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.2/coderhelm-macos-arm64.tar.gz"
      sha256 "59637fa128b73b22ce2895bc0a90ff3e3c37177ab64d6ab86cb071ca673e7f69"
    end
    on_intel do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.2/coderhelm-macos-x86_64.tar.gz"
      sha256 "a6bf50f41e27c582f37a719f92b084f6e3e72da559281ae9b137c84f07f56273"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.2/coderhelm-linux-aarch64.tar.gz"
      sha256 "b2eb35ae46a528fa921296613b165f04d3d455f12f82d22a1816d1275e3eeebd"
    end
    on_intel do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.2/coderhelm-linux-x86_64.tar.gz"
      sha256 "63b985d325512717ef70930db67b1c58d2ebc0e865fd48b08857d66f343c7e9c"
    end
  end

  def install
    bin.install "coderhelm"
    # macOS: the notification helper, so a click on a notification opens
    # the run (the runner looks for it in libexec beside its bin).
    libexec.install "CoderHelm Notifier.app" if File.directory?("CoderHelm Notifier.app")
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
