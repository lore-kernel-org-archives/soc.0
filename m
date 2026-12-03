Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309509;
	b=h+uqKXwU5cStkamAlDa1Qcc8R6/nOQjY9isARFEweyOSQQofT3ZRXriRn2ZrAAftKRLy
	 MmkhLYLu1pJR4CZfezwbuEyI4lMbeLMOOme/6QOlF8oNGiazhH1CcvbBq++Ebup+x25rA
	 L8kEtv+IvuMoiGhmqK9xAtZ5MM2ziCJutv/lmbPur5c3lOiLkUF2Z5akn3UTHb4AGds1f
	 SPvPlnBS0adg6zf12cKQpFCjCScT1JMTrzm8PrTw/XV+eCgOXiERrM7JslhuKqmktp0GC
	 8W0C8h4JqqwIKaffpU8/wKUy5Mh5uZ7XRQQkDjax2FqJc6uB+0dlO5ZlNZqAUGxWbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309509;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6iSBOkTd3kRsaBhBlsHe/Do9/1W5SzZSH4VMwNLzi/k=;
	b=XS3e7Sz9Z4S6GGINO6o9MwcEPgcQKOyZIdZXZFJH/SUT+V374QexdQ2sry1RFdgVHrhG
	 /SUSts2KM+upIHAxvooollS/PUttkjYQlhrCGeatHVp5SDfke9XahKtl48dkerhSsoIuf
	 tdq1KFTSN4DiMqW+GvqvelwV/A6M5rYd1xdXKK7Fbph3q0h5n+mwi2hyLnTeXediJf1NV
	 JnRBTEkiPqiVfKRobX7GqP9WRTCjnGvxHGRhysTb8ATRUS5yNsc1oEEnRhSIxIcLYwKOi
	 14ZH7wNP2BgrmSY3lVGlQHXZHQ1Cbq8vHl1vO4RJOLCThvWhxKqXLCrup0jpZgEJpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=T99h5gZv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=lcuWJx1V;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158D5606A32C
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 14:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=T99h5gZv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=lcuWJx1V
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id 4FC3813800A3
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 09:51:48 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 09:51:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796309507; x=
	1796313107; bh=6iSBOkTd3kRsaBhBlsHe/Do9/1W5SzZSH4VMwNLzi/k=; b=T
	99h5gZvDMKFyDSSVOFjO8YroZ1wJnkhYsf2Pp3OkYybI5rRIEvDqI5gNjmakgl1a
	ot/EXNQxtRoN10qqyNRJZMdlTdfVQxNKKNA/7lsyXejI1v33UnILVDiEIHPrsuQE
	YA5D9F3dIyvgElJMYiI4mNUqpi+6GSfG4MKjtspRU+wQvYgaJ3g/IkzJlwdUhb6c
	gnlLX1XvtpFkyL8a2kRibhTAtkFteqRvfvwmK/rpwr5bPkNndAvA+vx3Xdns1LwB
	I6qGtEvEXQ9IPPBYOu2rBdvd9K8WYwVQu5SzMRJqg+oNs2w+ggKDzxdtO0nFWFex
	qepsx+4CKMlNErKANg2sA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796309507; x=1796313107; bh=6
	iSBOkTd3kRsaBhBlsHe/Do9/1W5SzZSH4VMwNLzi/k=; b=lcuWJx1V5sYw1BStc
	+KF7dOD2mEr+/rRRs1AU50BtmUTGmFRSjKvLD471HH+ZzODI/K5I7u31la/OAYIy
	kAcpZl8/fxhE+U1xs5n0n92xWxCPbhbRYwkDro73PNLZEH15WaSeFI213YnM51jm
	y25RgqkQxId5/mcG/nSKY5mXzb0Wo8MWGk6JYY9APkh7s8YZ9m29KEMtm473DdTr
	Si0ZLBPymhkDmuyT5/au2NKHXTVnHnvm+Jpxbffa1Oo4/hH9alL2r3TSGl5Qf/iP
	mL8pEudjYBzGtTBrAuIGXSa5ylThNu+CQbDKie9yOnbLh3WkBnxbHeEwZ+8h+1rD
	g87LQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796309507; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:GvUsKnUiCDp5Egh9KjjDSlKGU+Xo1/qrt9ISzxjLfQH1jn1
	zwHKNSGKtqa5xWIAu+6+Ea2L6J38RKljzksR0hgj3U3k7blWl5UmgXffu4Y8/3XB
	1SfPiNEPSl2SYo/j+XXKNBN1OkUP26miRYzI5SUaprpXj5JYIs/EZtQUEVzdAefT
	f0YWqVEJEj6CfRSClsmT+dfOfYMTwWd1yzVagJHG6A5XKc+76tvD3Sg6qz9F+cNj
	84qwqJ5e7D4CMk6r7uNBXRsOh+y7RNUhQhDDRqyuzhJ+bsAsOYmCnmAYBaDj+VLC
	VSogwFdk3w9GQ2/WcSySKv2tQiDxuvvLuPJ27AA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lqK+n4gjjtyGh4d97wcgbVi/NnMoBhb1cpjIqlk8u9I=:yijIb7/dyNP+5O2Rw6Hio5TH5uw6nAgMFJ1Xd+bbx/A=;
X-ME-Sender: <xms:A4IRa6ndXVrb0p9brBL5xcFOwPb_es8iDkeQBZrs4cLLOnT3ZlMCUQ>
    <xme:A4IRa3B-aeUSqQXRQ04hKs9dmLzJn8ESFCxlouo1tLrK5b8-bXP-18OfXKGJK6xBU
    10v3egFF6zrhqNToUmPScBz7_8frtE7Rah0V2np6sKL7EywjoIEsb94>
X-ME-Received: <xmr:A4IRa8D9LURODNC8zEdYN3U0GxH_cdFpoCjzfIERTR1coCrtyB7e7l0my1m7Vg>
X-ME-Proxy-Cause: dmFkZTGPmWBg0R8YX1TPdf9E+2dYnBe7pyKKhlvWVFs86cldsHOABXi63wM8N6IEYbRVlE
    PLSDMA7+JrWDNMDGcleLRFmukyGQBNLI7gohEw4teQf8Rjjvp1xNId0Ps2bE9YRqGw0ADL
    1AZNjADn6OnZbuQRXTkIw2N65/lEJgKaQtDD1qJog4h8c2AUFGXgGy3NLGKUZCFC2CdYbm
    g7914beRR4fLIWdWDaBxaX+4IdQbtqJRMI1b3zWBbkxrOIfsniYpYVoGP7oC/oyO3i3iw7
    bHNVdKu6ktgHwL2yQhhCEGc68QgHDwuDQclUM1E8oPFtv8cYfBHh7umpgMVqyagJ1DJLp+
    zQ5CS9chc52XV6kuaQ0y7Wmu2Dgj4XsckKe/Cwye2O+/3IpiPFkGTM4xbVHHw7p3ksODNx
    bB0ZfqiQ4n+YJgxZkNxWqrCRbXDb55ekUCLo9Woa5DkbtnayGqHxLVEoYbuKZrxKesY9l5
    mMaYEjUojZKlE96o6Cl1ZlnQtmgTxwPVR3WbBT4xsUAhDcGIp75m6nZsqsBiPmkNFY+QtY
    xZT6TzMbjuUHpnunQXV6KJLSn+N53gW23f5s17jLRflLRpps/eLaRBH300g5vQFDEbpb0K
    1QetbG3/jnFZnqUXNAJKnmcjfT78Un4MEU4EsHl6oxhNHeT6tLdZkd+kV84Q
X-ME-Proxy: <xmx:A4IRa-HJrWS7OzDq8V2Z9EU6hr3vlkAKuPm698FdgDvW2ooRAnZzSQ>
    <xmx:A4IRaz6uRh3-AA2FgwP513HzetHfMJqDklGBU73ifwj9UmjFLaSqxQ>
    <xmx:A4IRa1RkrJ2LvH1WXGL-GnZ9ARaRS_e0Fc1HVi56UHgrDHqyeswixg>
    <xmx:A4IRa-7AtZz63ONWEbZd8LDjqYZuFk8g1KCNQhfvKDC31HHkghw_lw>
    <xmx:A4IRaw0eOfdlLDfQvNwyn0o4fPYp_6NBZezupYlBY_6bSuJfRpPdsaa6>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:51:42 -0500 (EST)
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
Subject: [RFC PATCH v2 4/4] arm: dts: novatek: Add NT98566 EVB 2V3
Date: Thu,  3 Dec 2026 14:49:51 +0000
Message-ID: <c25aed149a22218cd61c6d28b6559cb67145f8d5.1796308246.git.evan.zean@fastmail.com>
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

Describe the NT98566 EVB 2V3 and use UART0 on its debug header as
the serial console.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 arch/arm/boot/dts/novatek/Makefile            |  1 +
 arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts | 21 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts

diff --git a/arch/arm/boot/dts/novatek/Makefile b/arch/arm/boot/dts/novatek/Makefile
index a4e40e534e6a..50144caea57f 100644
--- a/arch/arm/boot/dts/novatek/Makefile
+++ b/arch/arm/boot/dts/novatek/Makefile
@@ -1 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0-only
+dtb-$(CONFIG_MACH_NT9856X) += nt98566-evb-2v3.dtb
diff --git a/arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts b/arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts
new file mode 100644
index 000000000000..7293abcdf9e4
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/dts-v1/;
+
+#include "nt98566.dtsi"
+
+/ {
+	model = "Novatek NT98566 EVB 2V3";
+	compatible = "novatek,nt98566-evb-2v3", "novatek,nt98566";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
