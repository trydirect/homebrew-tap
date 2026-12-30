class Stacker < Formula
  desc "Deploy pre-built self-hosted stacks to your own server or to a cloud"
  homepage "https://try.direct"
  # No `version` line: brew audit --strict rejects it as redundant,
  # because Homebrew scans the version out of the release URL.
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.14/stacker-v0.3.14-aarch64-darwin.tar.gz"
      sha256 "21bf6365601ca1e3767914c199e0090dc250cd56969ae03bc1d9ff18249a0245"
    end
    on_intel do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.14/stacker-v0.3.14-x86_64-darwin.tar.gz"
      sha256 "138590a0a95174a047a186fa63b11e032383362e7fb84a54c98ac0feb86173af"
    end
  end

  # Linux is served from v0.3.6 onward. The v0.3.5 assets were built on an
  # ubuntu-latest image that had moved to Ubuntu 26.04 and required
  # GLIBC_2.39, which does not exist on Ubuntu 22.04 (2.35) or Debian 12
  # (2.36). trydirect/stacker pins its release runners to ubuntu-22.04 and
  # ubuntu-22.04-arm now; both binaries below need only GLIBC_2.34, read off
  # the published tarballs.
  on_linux do
    on_arm do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.14/stacker-v0.3.14-aarch64-linux.tar.gz"
      sha256 "9d3b06e466d09af0491eac6f8b98fd18e2206bad68cd2f60fd9662e2d4ac772c"
    end
    on_intel do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.14/stacker-v0.3.14-x86_64-linux.tar.gz"
      sha256 "b88bfb127cbeaad8cdd250ebdb69b2bdd97c1c21784e3cf787bfbc40d8d6db97"
    end
  end

  def install
    bin.install "stacker"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/stacker --version"))
  end
end
