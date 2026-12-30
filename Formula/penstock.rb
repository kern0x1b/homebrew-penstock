class Penstock < Formula
  desc "Check, lint, lay out, draw and deploy BPMN diagrams from the command line"
  homepage "https://getpenstock.com/"
  url "https://registry.npmjs.org/@kern0x1b/penstock-cli/-/penstock-cli-26.12.2.tgz"
  sha256 "6bc971b6df5be04ff7a31750a22f23a1094b470994ae104e3305a22e2ce60a8c"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/penstock --version")
  end
end
