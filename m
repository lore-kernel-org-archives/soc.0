Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309497;
	b=KvRi8I9EMohdT7uNQwg94XzkMzCTIWAR1N8RHPjSuImEf2ehidcq728/kqcm08s7TToB
	 9thYJ+xJQUSxw6hbVnU/KOMNMiWlfSu9RPuufMueNLClZTuoQRCI+rIljIJU45L/qFBGz
	 PJJHFfwUt+AVX0e9VZTzwfS0uT7zVxjD9ihUcJg2xUbAQx23vmqiu7PK+rD1vIgamE/Ua
	 FSpu9O4Sgge0tCbTqoVp4X+0utaVF/f1w1F9HabZ3l7I5a9dSC4B/+R2Z+KomiAbJsCO8
	 c/0vnloUR5JrbVsrIUx6ic8a2Dk0EpSmWl4nFZiBS+kTKwymYBt3McgprtuGyMTIwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309497;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZO1zYOzXJRpptpaC3cgbL0D5iOWH4EqWDcMkolg2+js=;
	b=Y61QzBUkt1Hl8EeUVnL+z2cblAjRjoJqYpOZ2y3VyzRxxMDvYJjvcr7D3OA9gXTqVrc1
	 HrtVhss2Ie25wLS+h0PbQJfNkelnjTWKSjnE+bnBbW1OV+fOo47Cx46gHPPVMk/26e5yr
	 ddM2T1cCe+79gmjVZ+BaeaiJbytfDkaqRT2wLGjyshfItwz4dtMONCiDAJK597lXw0ZHp
	 NLPgWv+T9aHlqkoqYB+LE3ylMtvSOT13PCl1SBSdyBBWAg86g19gTkUV4/VrEvr0KCqFK
	 l34MVhsw1lBfoWB+nVErx4pnV1NtizmImoikMkvykqEZVDbskpqyIjC5nT2iBWMZ+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=XCeBWUZx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=n7w6XC70;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD68606A337
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 14:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD68606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=XCeBWUZx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=n7w6XC70
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 1D2A71380379
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 09:51:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 09:51:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796309495; x=
	1796313095; bh=ZO1zYOzXJRpptpaC3cgbL0D5iOWH4EqWDcMkolg2+js=; b=X
	CeBWUZxywnAOr25KBvCT9nFi2OrI8+rNENjBCvIEaA5dqLutqJ8FBfX1fcJlgWyM
	xB1A97j68BQRHYgs8YD2IsybOGguDIlfKtPvDkcuNqnIZnzDLp2dLSe3wtghhDgn
	IkfRfm5PH3m1yg39tAWKnUfeO1hmXosUlBv7MKQF7dL2CcmU0HwTj//ORy4K6U2P
	jNDH9d5Vm8JZQtfgQgndyeRqB4/K729wR1CpHar1dy4n/O29lCaQvRZP9BDmeF3u
	IUanQ3ovkpbCW7aGUrnmGoJ3o/tGXFGwfrxKVOCnLJDKQtW/hUPL7ncMWMG8wEZZ
	bq/yhk4ZM9cU7QTrAEuRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796309495; x=1796313095; bh=Z
	O1zYOzXJRpptpaC3cgbL0D5iOWH4EqWDcMkolg2+js=; b=n7w6XC7001yrWQzvG
	0li2WQwSoMSuRECnf9Kj2jq0wePvHzf0icHziYet6UBsqHcb5uIVrnyuEQiOQ67P
	v/qLj6X84CjkK488EJfa91+eI5rssKUH9MGeyVYtdLa1bbhFta0c4BM3tW6GUMnb
	z8iZpSmQNvXWozyfZJsRnmSBkvoAIHRnpmRvsraY5DbD+UaQ+UDuvalUCsM6+rz0
	0XtJKpcUL8Lz+6o1kscXgLnq9ppQfxUiRBKflz7l2hDd8eSbUnHvYHzhgMix22EZ
	B/xMNG8WddcNEBf9qdRVN1ObyROvqQ38HxGwu+gAQ4UAL+UM53hu3tSzenwis1HR
	0PCHQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796309495; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:SSfxjEucodijR1Z4M1vKFpFcp9mFyoGlEbzg2RHZAxOBwoN
	gCIH1Ql1FuFmuDi/nLc5fHQX4qI3MafWo9L83ilA/na/NnduKOZDwKnIf0KRrGEj
	y5i8jbw69aWG7UTa7+AwWNjFysjJWamDCyPDtV17T3/AQvuzOw0S9B2T6fl4a0+l
	nxRj2WSQZZTwfA03B69wYxE76huTgGZDaZt/GuZ9OUT5LuVL4o7JHMZfux6AeSMv
	UytLJP2KKBl41BPZab3LHfHh2U6HBcPqfayYt9sIKQ8ivIhqQBAkEObpA0fR+ZoL
	i69B3cOlyp/3l34TqHNNdY+ME833AL2f+8MMPFA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nu9pgP611Xi/8P0FLZIKu7xD0fybMJ4RqivXE3G3SMc=:ncphN08nMWyoIWWsx+8P+nvs5wEo6DI+0mQHehe30fc=;
X-ME-Sender: <xms:9oERa7_Jl9gq1x509YbBnlzci4dSYEOv31fZubcfE7sNZqm82eyU9Q>
    <xme:9oERa87HdmZPdvKSTG_11xmxCHJ8qA8PWvkEmbo8UvFaEaCA_FCz8a1y4QvnRsjzH
    ZPLu1Gp8RdSPgrMcyJubvucgcuRbnTGQ0uAa4c-wEorI4s3RCA-dKn1>
X-ME-Received: <xmr:9oERa8auaE357HOKnSv7HNOamjdTR6HsG5ZM23iPibdfKh1BHyeI3WlqNfK4RQ>
X-ME-Proxy-Cause: dmFkZTGxyObd+2VxSNZo9z6i971A6cblXt10hrTIkEJiQuGymd4Jx8/6gVqUi4QbciOJs/
    MvOLYqdKdsqzCOF+GZt7tDqFg6Jjd3G0jX7Y41kzZftSAaOGbhDOvhqVNsfSEbT79SiSw+
    4KvhPs8diLC8iG/ROV3jjfZKP7OoNCnm2z39nAhkEYkgq+RnPObsBtVxexlUNYWpgyW8i+
    ltxtEYAE0GWDV7CSsFnlFeDwNboJN7PJD50mZpJHZ1HPBBticWQ0NX30UAwYNOpUNKzeBV
    uac9Um69RvqPTi7OVcfDrLjg7SIa/MryKSvQpolCphTGKMA0+sVjqKTkYyTqm5KAyjQPaC
    /dOXlyGdj7LWrkxsOwjnQU0aqSC+vLoHdSViXp9P5hH+ZcRNAtNWg3UoFHvtGJCJcfGzID
    1IPmz6d+2uQz9vOOBeH1AWouyM86OwMUWpxDxdFsAvP7YdmtiRn04Mk66dN/d7hR22cV+M
    GCQgt09CJ9yq83a1nOsqrktz560r1QFZzXqUlPWQ1QPQoCVaGEGKEbKI8yKGi7cyTzK9zL
    lRh1gty1Xt8vu1Wuvx37Zy4ATj/Pr3LxIV51KQ3d3qWl1W3lFug4fF6dZ6OJnQ1wpPaux/
    CGyPjAG04+RBER+6fb4XFgjTF6+2jqpuHqMgrhl1qrqgKD6GWCeklvqF0Lew
X-ME-Proxy: <xmx:9oERa2-NPnNuW2Wl5DHN0uSIn_sQmrpyEalgYkk07GLUageTEo0GzQ>
    <xmx:9oERa7SFg8sWzpPhnABKlTussmgtJn78hvJX41u_X5abIG9P5jnpHQ>
    <xmx:9oERa5Il8Guh72f45QVzVfVg9OGb0EtdRUXcmTmILYK0zNkbgFraEw>
    <xmx:9oERa1S8VDhu01PjW5A-wwwtdop4B7my_ZH3qMvViwEO5Vu33dBjig>
    <xmx:9oERa2NBNtgwjfRKU643et7dclvRfrLmOATeTdV37pv6yVkuINFx-2qz>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:51:28 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v2 2/4] arm: novatek: Add NT9856x SoC support
Date: Thu,  3 Dec 2026 14:49:49 +0000
Message-ID: <b553807aeaed824e9f51b0cabbfd97dce5987b5f.1796308246.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796308246.git.evan.zean@fastmail.com>
References: <cover.1796308246.git.evan.zean@fastmail.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the ARMv7 platform option for NT98560, NT98562 and NT98566.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                   |  1 +
 arch/arm/Kconfig              |  2 ++
 arch/arm/mach-novatek/Kconfig | 22 ++++++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 arch/arm/mach-novatek/Kconfig

diff --git a/MAINTAINERS b/MAINTAINERS
index ab5350eaacc5..42951d66a72c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3374,6 +3374,7 @@ M:	Evan Zane <evan.zean@fastmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	Documentation/devicetree/bindings/arm/novatek.yaml
+F:	arch/arm/mach-novatek/Kconfig
 
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a7184a..051ce5addff9 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -421,6 +421,8 @@ source "arch/arm/mach-mxs/Kconfig"
 
 source "arch/arm/mach-nomadik/Kconfig"
 
+source "arch/arm/mach-novatek/Kconfig"
+
 source "arch/arm/mach-npcm/Kconfig"
 
 source "arch/arm/mach-omap1/Kconfig"
diff --git a/arch/arm/mach-novatek/Kconfig b/arch/arm/mach-novatek/Kconfig
new file mode 100644
index 000000000000..f81a07aae316
--- /dev/null
+++ b/arch/arm/mach-novatek/Kconfig
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+menuconfig ARCH_NOVATEK
+	bool "Novatek SoC support"
+	depends on ARCH_MULTI_V7
+	help
+	  Support for Novatek ARMv7 SoCs.
+
+if ARCH_NOVATEK
+
+config MACH_NT9856X
+	bool "Novatek NT9856x SoC support"
+	default ARCH_NOVATEK
+	select ARM_GIC
+	select ARM_GLOBAL_TIMER
+	select CACHE_L2X0
+	select PM
+	select PM_GENERIC_DOMAINS
+	help
+	  Support for the Novatek NT98560, NT98562 and NT98566 SoCs.
+
+endif
