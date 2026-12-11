class Jtdict < Formula
  desc "Command-line interface for macOS Dictionary.app"
  homepage "https://github.com/jurassicteddy/dict-cli"
  url "https://github.com/jurassicteddy/dict-cli.git",
      revision: "79c46168d94db8740d0c52012aee1b97d2cd2758"
  version "0.1.0"
  license "MIT"
  head "https://github.com/jurassicteddy/dict-cli.git", branch: "main"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura

  conflicts_with "dict", because: "both install a `dict` binary"

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/dict"
  end

  test do
    assert_match "dict #{version}", shell_output("#{bin}/dict --version")
    assert_match "usage: dict", shell_output("#{bin}/dict --help")
  end
end
