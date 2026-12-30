class StatusPanel < Formula
  desc "Self-hosted status page with uptime monitoring and a probe agent"
  homepage "https://github.com/trydirect/status"
  # No `version` line: brew audit --strict rejects it as redundant,
  # because Homebrew scans the version out of the release URL.
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/trydirect/status/releases/download/v0.2.4/status-panel-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "344d9ee6f73e6e0545f065477428fb031785f49893b4bb7d3c3343a88ad25a99"
    end
    on_intel do
      url "https://github.com/trydirect/status/releases/download/v0.2.4/status-panel-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "a5077ce82bf95b6e427fd47c96d264a77f7b5e3b8f9d029325809653ef5b8f4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trydirect/status/releases/download/v0.2.4/status-panel-0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "13a7a5ed429fb53bef259baf6747464b08527990e6d015e9521bd0c059deceb2"
    end
    on_intel do
      url "https://github.com/trydirect/status/releases/download/v0.2.4/status-panel-0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "373dd47cb4a864c4157984639b6c6bdcab5d0746ffe9a65fb3074a5dca3f32f6"
    end
  end

  def install
    bin.install "status"
    pkgshare.install "templates", "static"
    pkgshare.install "LICENSE-MIT", "LICENSE-APACHE", "README.md"
  end

  def caveats
    <<~EOS
      The web UI loads templates/ and static/ from the current working directory.
      To serve the UI from another directory, copy them there first:
        cp -r #{pkgshare}/templates #{pkgshare}/static .
    EOS
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/status --version"))
  end
end
