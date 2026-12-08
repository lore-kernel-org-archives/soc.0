Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758352;
	b=r0HphREbEqftFEqzXErhbYOeD2K1X1KEL26IB4EjnRzazTQNeZH9FiMrXRgFannfOBSt
	 ZcmRnFhpkWBE8Mgm9SfvmIt4zIpOXTC6dG1SaG0Y8xnGmWh3lm+4LVVrafZfHKbbLBNpv
	 A7vO+49N35mLBIl2roLT2kEz9YcOLzVmaaHHqTwAmAkA8e5NpBedgGczGX+vsuE30I8qV
	 AK+G09WMRU6f4s9ovXGLKgJKRge/OZdjYCEFzLyjg01NMwz7JmjnoyL1X3vuXbAoWS703
	 ZMGugxo3jxt9MpDOiYBxwbCdhAp4A6y2tqkOKadmzFHgAWcK0GskU1VVjb+2ly3q3HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758352;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=sDJAi0c5TgXLvjsqrwDx5Q+6yn/VEv7p5J2/5qhpFy8=;
	b=L35T5+fzvhCShg18DxPWX9RnrDBdvEr0I939lbryxE+Kgo4vw8Xsz1GFm10y/hjpVJw2
	 42c8H2/VlTOSvQUMtjl1NMgUR2/qn8fQMVXQYsrQPxR2LPgTXQHxH5tUyNDaf1ivLDxKn
	 xysFEazcja0PU4sCVnwiytyxFqsbpnDZPVYgZmhjDoHSbtst6IOEZ9RxtpML/cVNv9GFS
	 rQULtN3bb6ritfprrejq4mpZJxi4siyPqTvM62zBvcuY2SsTM3e4ELYp7p+4ZlhxKk6H3
	 6odn16PWwqjRJ8luPUHuN369G46ogvJhud+xZA11KnnI8zEv8wan69wOLwvIyAnchVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="J/Yv/kRq";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FE8606A339
	for <soc@lists.linux.dev>; Tue,  8 Dec 2026 19:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FE8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=J/Yv/kRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=sDJAi0c5TgXLvjsqrwDx5Q+6yn/VEv7p5J2/5qhpFy8=; t=1796758352; x=2112118352; 
	b=J/Yv/kRqSlOUE4iB3TZc498gZDop700BlyezYBrVSUddcpNSlKmAuRzzfWOn6Ayu4B6j0Ri/7KB
	70jlLzSjrhXuR6zND2Gi8f5AJ1BtXDDPsUMcznXSyF/Xtypob0QwNqR9LPZIpXA3QH32XmK5i6EAr
	AkH+3YzrrF2qG6/7Dpd13qa8UR+lGmQNfhcKRZuOjOftkd1kDcy5OtK6icNKEvBqtd3XqYk8VmpFd
	KvB08bQduVl6Cbtg2/J7LzESQG/N3g6gfLAunkJSWIPqkDkvLJX62czAbA95P8Csv5Xv03g4r9t03
	hRe7BpAfQqznmGF8F2VTcDM3xh4JI7hxn26Q==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0vN-00000003cRA-0SvB;
	Tue, 08 Dec 2026 20:32:29 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:39 -0300
Subject: [PATCH v11 15/16] perf: Add an option for common table for
 build_tables()
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-tonyk-syscall_table-v11-15-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
To: Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmanon <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 linux-alpha@vger.kernel.org, linux-s390@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 linux-mips@vger.kernel.org, sparclinux@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Magnus Lindholm <linmag7@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

build_tables() parses the syscall table files for perf. Add an argument for
concatenating a common table to the local arch table. This is useful for
architectures that have moved to the new common syscall table.

While here, add an extra [[:space:]]+ for the ABIs parsing to ensure that
it doesn't match substrings.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 tools/perf/trace/beauty/syscalltbl.sh | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/tools/perf/trace/beauty/syscalltbl.sh b/tools/perf/trace/beauty/syscalltbl.sh
index e70a8c79e019..241ca2447a0a 100755
--- a/tools/perf/trace/beauty/syscalltbl.sh
+++ b/tools/perf/trace/beauty/syscalltbl.sh
@@ -36,14 +36,24 @@ build_tables() {
 	outfile="$2"
 	abis=$(echo "($3)" | tr ',' '|')
 	e_machine="$4"
+	common_tbl="$5"
 
 	if [ ! -f "$infile" ]
 	then
 		echo "Missing file $infile"
 		exit 1
 	fi
+
+	# if there's a common syscall table, join to the arch table
+	if [ -f "$common_tbl" ]
+	then
+		aux_file=$(mktemp /tmp/syscalltbl.XXXXXX)
+		cat "$common_tbl" "$infile" > "$aux_file"
+		infile="$aux_file"
+	fi
+
 	sorted_table=$(mktemp /tmp/syscalltbl.XXXXXX)
-	grep -E "^[0-9]+[[:space:]]+$abis" "$infile" | sort -n > "$sorted_table"
+	grep -E "^[0-9]+[[:space:]]+$abis[[:space:]]+" "$infile" | sort -n > "$sorted_table"
 
 	echo "static const char *const syscall_num_to_name_${e_machine}[] = {" >> "$outfile"
 	# the params are: nr abi name entry compat
@@ -60,13 +70,15 @@ build_tables() {
 	# those without. This default behavior of sort differs from that of
 	# strcmp used at runtime. Use sed to strip the trailing 0s suffix
 	# afterwards.
-	grep -E "^[0-9]+[[:space:]]+$abis" "$infile" | awk '{printf $3; for (i = length($3); i < 20; i++) { printf "0"; }; print " " $1}'| sort | sed 's/\([a-zA-Z1-9]\+\)0\+ \([0-9]\+\)/\1 \2/' > "$sorted_table"
+	grep -E "^[0-9]+[[:space:]]+$abis[[:space:]]+" "$infile" | awk '{printf $3; for (i = length($3); i < 20; i++) { printf "0"; }; print " " $1}'| sort | sed 's/\([a-zA-Z1-9]\+\)0\+ \([0-9]\+\)/\1 \2/' > "$sorted_table"
 	while read -r name nr; do
 		echo "	$nr,	/* $name */" >> "$outfile"
 	done < "$sorted_table"
 	echo "};" >> "$outfile"
 
 	rm -f "$sorted_table"
+
+	[ -z "$aux_file" ] || rm -f "$aux_file"
 }
 
 rm -f "$outfile"

-- 
2.56.1

