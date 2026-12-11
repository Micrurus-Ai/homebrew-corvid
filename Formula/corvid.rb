class Corvid < Formula
  desc "General-purpose programming language for AI-native software"
  homepage "https://github.com/Micrurus-Ai/Corvid-lang"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  # NOTE: sha256 placeholders below are filled in automatically by the
  # publish-managers.yml workflow in Micrurus-Ai/Corvid-lang on every
  # release. Do not hand-edit unless cutting a release manually.

  on_macos do
    on_arm do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-aarch64-apple-darwin.tar.gz"
      sha256 "4e1b53ba72418b96a335bcc0141dde5fa159abd184455184c64f265ac08e8efc"
    end
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-apple-darwin.tar.gz"
      sha256 "10bcf0f8a3a8baff9a50a44ed60b01b7d49ef48b6875c3851d78d756bff2c953"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Micrurus-Ai/Corvid-lang/releases/download/v#{version}/corvid-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4233833d600048ba8c2629d19207203c418da0e39b2d90e045687a36f1f8bbf4"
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
