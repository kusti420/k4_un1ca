#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pkg=org/ichthys/abyss
# Use the install sheet's comparator and the package reader's actual grammar.
{
    echo 'import java.util.regex.Pattern; class Order {'
    sed -n '/private static final Pattern SEMVER =/,+1p' "src/$pkg/ModuleSpec.java"
    cat <<'JAVA'
    public static void main(String[] args) {
        String[] cases = {"0.9.9", "1.0.0-1", "1.0.0-2", "1.0.0-10", "1.0.0-alpha",
            "1.0.0-alpha.1", "1.0.0-alpha.beta", "1.0.0-beta", "1.0.0-beta.2",
            "1.0.0-beta.11", "1.0.0-rc.2", "1.0.0-rc.10", "1.0.0-rc.18446744073709551616",
            "1.0.0", "1.0.0+build-1", "1.0.0+build.2", "1.0.1", "1.2.0", "1.10.0",
            "2.0.0", "18446744073709551616.0.0"};
        int errors = 0;
        for (int i=0; i<cases.length; i++) {
            if (!SEMVER.matcher(cases[i]).matches()) throw new AssertionError(cases[i]);
            for (int j=0; j<cases.length; j++) {
                int want = rank(i) - rank(j);
                int got = compareVersions(cases[i], cases[j]);
                if (Integer.signum(got) != Integer.signum(want)) {
                    System.err.println(cases[i]+" vs "+cases[j]+" got "+Integer.signum(got));
                    errors++;
                }
            }
        }
        if (compareVersions("1.0.0", "unknown") <= 0 || compareVersions("1.0.0", "2") >= 0)
            throw new AssertionError("legacy manifest ordering changed");
        if (errors != 0) throw new AssertionError(errors+" ordering failures");
        System.out.println("Abyss: "+cases.length*cases.length+" module version comparisons passed");
    }
    // Both builds following 1.0.0 have the same precedence as that release.
    static int rank(int i) { return i==14 || i==15 ? 13 : i; }
JAVA
    sed -n '/static int compareVersions(/,$p' "src/$pkg/ModuleInstallActivity.java"
} > "$tmp/Order.java"
java -XX:ActiveProcessorCount=1 "$tmp/Order.java"
