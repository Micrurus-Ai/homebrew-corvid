class Corvid < Formula
  desc "General-purpose programming language for AI-native software"
  homepage "https://github.com/Micrurus-Ai/Corvid-lang"
  version "0.2.4"
  license any_of: ["MIT", "Apache-2.0"]

  # NOTE: sha256 placeholders below are filled in automatically by the
  # publish-managers.yml workflow in Micrurus-Ai/Corvid-lang on every
  # release. Do not hand-edit unless cutting a release manually.

  on_macos do
    on_arm do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-aarch64-apple-darwin.tar.gz"
      sha256 "a13dfb4ffbeec839ebb1b2234f968cb45039ac1e2f8274cc778bab574890b3d9"
    end
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-apple-darwin.tar.gz"
      sha256 "4b603a3069c7fc383ba71341217e2c385e65b1199e1e2d974e497f6bf5626a27"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d308e183c42805d0f61e624fc007c35d18ff04258ca725fc65f50f21ca077293"
    end
  end

  def install
    bin.install "bin/corvid"
    # Place stdlib next to bin/ so `corvid new` can vendor it via the
    # find_std_source `<exe-dir>/../std` resolution path. current_exe on
    # macOS/Linux canonicalizes Homebrew's bin/ symlink, so this layout
    # is what the resolver actually sees at runtime.
    prefix.install "std" if File.directory?("std")
  end

  test do
    assert_match(/corvid/i, shell_output("#{bin}/corvid --help"))
  end
end
