class Jtdict < Formula
  desc "Command-line interface for macOS Dictionary.app"
  homepage "https://github.com/jurassicteddy/dict-cli"
  url "https://github.com/jurassicteddy/dict-cli.git",
      revision: "0ec331583c636729312f2ef4585f7697c7bcd39a"
  version "0.1.0"
  license "MIT"
  head "https://github.com/jurassicteddy/dict-cli.git", branch: "main"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/jtdict"
  end

  test do
    assert_match "jtdict #{version}", shell_output("#{bin}/jtdict --version")
    assert_match "usage: jtdict", shell_output("#{bin}/jtdict --help")
  end
end
