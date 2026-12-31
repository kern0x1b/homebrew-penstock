class Penstock < Formula
  desc "Check, lint, lay out, draw and deploy BPMN diagrams from the command line"
  homepage "https://getpenstock.com/"
  url "https://registry.npmjs.org/@kern0x1b/penstock-cli/-/penstock-cli-26.12.3.tgz"
  sha256 "c6d248598d027a9158f3aa393106d0a555aebd08a2e9bd418ac6201bf65f40da"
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
