# Rendered by RepoQL.Core's publish workflow (build/homebrew/render-formula.sh).
# Do not edit the rendered copy in the tap by hand — the next release overwrites it.
class Rql < Formula
  desc "Structural code index that gives coding agents extra senses"
  homepage "https://repoql.com"
  version "1.7.25"

  livecheck do
    # FormulaAudit/LivecheckUrlSymbol misfires here: it treats the first `url`
    # call in the body — this one — as the stable url and suggests `url :stable`
    # against itself. The real stable urls live in the on_* blocks below and are
    # versioned, so they cannot drive livecheck. Audit waives that one cop via
    # --except-cops (inline disables are rejected by `brew audit`).
    url "https://downloads.repoql.ai/latest/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://downloads.repoql.ai/1.7.25/osx-arm64/rql-1.7.25-osx-arm64.tar.gz"
      sha256 "f5c01f06b213724188169c700dd55d3731405d28b5aceeb0e42782b4613223ad"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.25/osx-x64/rql-1.7.25-osx-x64.tar.gz"
      sha256 "7d5cd064dcde645319eb8748f8bcdf8787b6b4e7d8b6100d2901917feea750e1"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.repoql.ai/1.7.25/linux-arm64/rql-1.7.25-linux-arm64.tar.gz"
      sha256 "c3d636a1c3baa7965f3a6c3fbc9e6a096d9c9f3678c2720b018d4583b9ad33dd"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.25/linux-x64/rql-1.7.25-linux-x64.tar.gz"
      sha256 "81ca18e28ec649b642174880045bdbd3634c0ed68e452ec700b028a05e3e1804"
    end
  end

  def install
    bin.install "rql"
  end

  def caveats
    <<~EOS
      Run `rql install` to set up agent integrations.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rql --version")
  end
end
