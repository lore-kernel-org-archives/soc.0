Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758311;
	b=0kfIiN69ouoTKb0G+1k+NeuvwOW4qG9Rg/gXuH3W8ZZz9znXaDs9xDnsjUIrBKzWjYqA
	 rTJA7W5RpMJ/nHPH5bN724UWUmZwG1qvZJj0AIB7x9W0+M8jTo8txbWoWNXO2BR7XSh2s
	 lmecMFmIcO5w57uMVF+SkSdfkX8ykL92ql9Z4h5ZCsNzdBIQqxKUNYqJwpnu1FDSuLAhO
	 kmYKbSFZp3h/VzdrJi1y51toVyf4K2RALytSyTd2yrxnsLZVQI8XSmkXNgO31sXF1kvHZ
	 ks+yL38bcs2LWcvZTuKB5aA7Ttr1RKCb9QcOkg0YVLXFY6RaJrcxiIwO9s5dweAUisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758311;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=U107zihLSeqN90jyCtOXfgC5pV3gPuR6JZHF6FXulvI=;
	b=3sznx7gGEhpPKGupMv1rFDwvoIu+pwvdobhFo31BuWn3zoU83vGeghymh7UBuWXL6ZTT
	 bVXdFOicvsOr5qvIfx7hIjOx67gmGlO5RjR78lr83reNaSu/uyetqkxkNOJM1gXaI9kmf
	 qAgVHCb5GOBw9FOJhJBm9SlCKUe6Mx8TZmLEvleClk0WqVV2CE7I8dfaSG4ugig9yhB08
	 rd5VtaUIsiZUrkTnLtRxEZvHqC3y1HEQCdCXu1Cix61VN8FkShbCkLZvlsxfDTEUIohZ/
	 62z/7dRCaFKdpJjPr0D/bKjSta8Zun5cNTbc86BE3j79aiO+nlEX77jN/UgYayjtZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="N+/WuGj7";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E481606A68C
	for <soc@lists.linux.dev>; Tue,  8 Dec 2026 19:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E481606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=N+/WuGj7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=U107zihLSeqN90jyCtOXfgC5pV3gPuR6JZHF6FXulvI=; t=1796758311; x=2112118311; 
	b=N+/WuGj7sg6O9SzBNEn6dCJIUg8mfC9PrGqcw0QPfxqtab0oopNMAuaL1vFyJNaomMaytBNIUw+
	+oOKo5N/xoKM47ed6ANnHzGAYvpI0bL80Bssu/D+Wn6KEM54tA3i8f0Om6CaZJfiXt/yvaS1n0ZsS
	JIi8YisUiyUhYaKhXjSSr2zneTjxU/shmYjA6uGpOWKEDPbM07KgPJop3JbRs1Qco5lZxM6IWCl1U
	Gp5ABfeXkRLCEOeuqEe5TO66NdUrrXyJ7FVpjJLvXC+/RVE+RRm1oIcduQc8GjV0M2IDmxcWvtoeI
	JuTApFrKDJlIEvdr61h0WIRe6fCjCPjHsNQg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0ui-00000003cRA-0a2G;
	Tue, 08 Dec 2026 20:31:48 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:30 -0300
Subject: [PATCH v11 06/16] mips: Remove duplicated syscallnr.sh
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
Message-Id: <20261208-tonyk-syscall_table-v11-6-6785839ca190@igalia.com>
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

The common scripts/ already have a script for generating the numbers of
syscalls file. Use it and drop the custom script.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 arch/mips/kernel/syscalls/Makefile     |  7 +++----
 arch/mips/kernel/syscalls/syscallnr.sh | 26 --------------------------
 2 files changed, 3 insertions(+), 30 deletions(-)

diff --git a/arch/mips/kernel/syscalls/Makefile b/arch/mips/kernel/syscalls/Makefile
index 56f6f093bb88..1bfc2346d100 100644
--- a/arch/mips/kernel/syscalls/Makefile
+++ b/arch/mips/kernel/syscalls/Makefile
@@ -5,16 +5,15 @@ uapi := arch/$(SRCARCH)/include/generated/uapi/asm
 $(shell mkdir -p $(uapi) $(kapi))
 
 syshdr := $(srctree)/scripts/syscallhdr.sh
-sysnr := $(src)/syscallnr.sh
+sysnr := $(srctree)/scripts/syscallnr.sh
 systbl := $(srctree)/scripts/syscalltbl.sh
 
 quiet_cmd_syshdr = SYSHDR  $@
       cmd_syshdr = $(CONFIG_SHELL) $(syshdr) --offset __NR_Linux $< $@
 
 quiet_cmd_sysnr = SYSNR   $@
-      cmd_sysnr = $(CONFIG_SHELL) '$(sysnr)' '$<' '$@'		\
-		  '$(sysnr_abis_$(basetarget))'			\
-		  '$(sysnr_pfx_$(basetarget))'
+      cmd_sysnr = $(CONFIG_SHELL) $(sysnr) \
+		  --prefix $(sysnr_pfx_$(basetarget))_Linux_ $< $@
 
 quiet_cmd_systbl = SYSTBL  $@
       cmd_systbl = $(CONFIG_SHELL) $(systbl) $< $@
diff --git a/arch/mips/kernel/syscalls/syscallnr.sh b/arch/mips/kernel/syscalls/syscallnr.sh
deleted file mode 100644
index c190bbefbfc2..000000000000
--- a/arch/mips/kernel/syscalls/syscallnr.sh
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/bin/sh
-# SPDX-License-Identifier: GPL-2.0
-
-in="$1"
-out="$2"
-my_abis=`echo "($3)" | tr ',' '|'`
-prefix="$4"
-
-fileguard=_UAPI_ASM_MIPS_`basename "$out" | sed \
-	-e 'y/abcdefghijklmnopqrstuvwxyz/ABCDEFGHIJKLMNOPQRSTUVWXYZ/' \
-	-e 's/[^A-Z0-9_]/_/g' -e 's/__/_/g'`
-grep -E "^[0-9A-Fa-fXx]+[[:space:]]+${my_abis}" "$in" | sort -n | (
-	printf "#ifndef %s\n" "${fileguard}"
-	printf "#define %s\n" "${fileguard}"
-	printf "\n"
-
-	nxt=0
-	while read nr abi name entry compat ; do
-		nxt=$((nr+1))
-	done
-
-	printf "#define __NR_%s_Linux_syscalls\t%s\n" "${prefix}" "${nxt}"
-	printf "\n"
-	printf "#endif /* %s */" "${fileguard}"
-	printf "\n"
-) > "$out"

-- 
2.56.1

