Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312219;
	b=Pk6Up3gIGdjkd3z811Qa5yjynZnbViynwBKAu6TnfWDGJkbZovD55zq/9wsdN/L48wOT
	 GGaq+0S2oDcset0KDq1zHilLV+WsZovkjyPbQ+yA+1r2iso41QH4EFGcK4FE4k4UJsc4c
	 BI+CldOxMSMEA9ojq87kKD+o01eL64zTaQxDP2udkAx3NXwA+s/LROQ6ukX+pzCSeEn1V
	 2i0JdS0ANTdQLr5AFBMmtR1FKbLGl3y72VblJAJSalx+VNSEfRgmLYw0Fx2SUEK14dqd4
	 Zb/p38Ci37tRkFJY0dix4jnr4D9idF8p4tFRd3qzfuHsMBlj4hGIV9DivoWnhk6YEhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312219;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=6iSBOkTd3kRsaBhBlsHe/Do9/1W5SzZSH4VMwNLzi/k=;
	b=CwToCLtWw5lDgIooFomjg6SL9ECATXFbRNND7Q+TeoGD2frPV6vSJLWS/r9FnPSGo6V5
	 gsYZ2QtcESvlCNI+dlbhAeauWGwueZvtSS5lmibCAs9vLm7Uskqqk/XxAFfh74f4BLFqh
	 9BqMp+M1Xpa3bzDoxJwEUX5VxUkZbn3N8geAyeDVW63mdxG2xxk+yU3bQBbRuypmvkByL
	 iaLgvbj5H3JBAXY7+1gJ+LNQt5iHdKPVEYCjRXhJOIPZG2ECTMty5NJLnlOXGE0VLl12+
	 pIn2sSP6Wiz3hhhQQxbbT+kLFKNMJ+pY3PxBCx4Bc2fpOs7EaGV8sSJ6Cid37ug5Iaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=jFKvjSB7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=CWSFJ2XP;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A195606A32C
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 15:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A195606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=jFKvjSB7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=CWSFJ2XP
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id 80898138036F
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 10:36:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 10:36:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796312218; x=
	1796315818; bh=6iSBOkTd3kRsaBhBlsHe/Do9/1W5SzZSH4VMwNLzi/k=; b=j
	FKvjSB7wZUZ6A1aL5KaayWTGU73YOoSsWHsaya62D3I56JoHN2ogb8QpmhqGJ1fk
	CkMB1jvHmTUX8CfLWFFkG1HDamGt/xM1t+Izs3zwcT3EIsGeL5zE+qkNO65HNcX8
	L1b2JhlmyXyRAxVnLAhLQPmHU0iXQwpOZNpwkMk3LAl4EoelWALwWcp7OUDEwiRl
	e3tD5cXWfoCiiZ1rurFERoL6Li3zXwHG+yLvjKyNv0OWj4INzssdPtyyy9gxGhfv
	Mr5RMA+jOqpQSQyKhoSXYbbqd+f4fwt7czYX6CkSDqOHZ+JV4CaMgJRCp6Nni4SP
	s1FdODS3YzrDljfo6kFcw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796312218; x=1796315818; bh=6
	iSBOkTd3kRsaBhBlsHe/Do9/1W5SzZSH4VMwNLzi/k=; b=CWSFJ2XPYX5x30YEa
	HwvhlG0nNA3bi6eARHXPqdbiIkgZ/8z4qnXv/cyHGGNjWnqQdwrROr7/pO5ooJ/S
	lNuwsN50lRnnPRzWCLsV9QZGvFn0gfQjg35DnVMaknooTmG+bzFD/+9cQ4ZqiI0w
	wSe0VL+o7qEkeCYix/RSJMDbJTLB6T4Ux4g/56vqa70DXZcCs/DKh1UDoLP/efFq
	c8VVGcOEWD9YTgmX5/O+dWCNodznZbxfXx4foQ4FKvkeoS79ECoOBX+0HvOCkdwQ
	UCZ/gVvO7I/GkphA62kyroUMeHQkdqJ9W9URf2Wg00Yib7keXYIED3Az3n7IyxwC
	lRCkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312218; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:lEefAS3+LUX6b0+MK8advVWoYaUd8X0gOXnutK99zwU08DE
	Hd17bBM/+8hsV4kAlks5jUxidxCdUff+7eV/z+A+cFNL1EoDF4/1XOjbQGA4ER+P
	C8d0ki9dNjeSJiDF2/k/rhjlxoHlEofU6DF8e4R/LXdb5MQmzFHjC4wBMEzsKk3M
	Nu6sCw2SfKR1PsKRk6k8we4T196SJ3y2XOvgWL1F6mrgAtSpsiDR5A1dLy42iyeJ
	bUpzYJFuKcJR7wAhIfFeCP+x/rMKaUsz2Yk2C34Sf5yitfYzhKr+N1nqKw/TXJPK
	yegLfzy5Pmk6Lran++UkZ6T4GBRMTza4LCCcZEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7ulQxP7f2L0JgEBtgbK4jk1F/uV5Ogu8ymaOCssoCxs=:yijIb7/dyNP+5O2Rw6Hio5TH5uw6nAgMFJ1Xd+bbx/A=;
X-ME-Sender: <xms:mYwRa1Oguy7tP55b1u43-lqEtWS_jkXk37xqIdwJ6PL8ViDeQueFdA>
    <xme:mYwRa9Ic8m5ZKTkHfbSsVHBDHMQxRSNJi7cvKqlI8cbINvSu1REqnIhmfB97_vnKQ
    ce9cENS2HJrWohH9M-_jsOj3jeQL2SJjMPK-1hEFPyLS1mcgGNYJC5T>
X-ME-Received: <xmr:mYwRa3p5_Y9ZUQ0sXac8S_DgWQ4xMrQUuoXBpq97aOF36GyUjRray1FSWRw>
X-ME-Proxy-Cause: dmFkZTGW90PBguxfb0eyAUwsGM15bHzEBT2ehMnjqJGR29MBeX0sfdicLZ1hxEs2qpBwf+
    4N8rz0jBNEuXMuR6hqq2qiQT6MkTbWIitjbd+vuKQXKjN5/1TzOS6HGrgX2ppvPG8oFweU
    yebhYVTfNXXhkiS3IgkEk7eSpuRvKSejEQJWETRv5HgYOnr6utZ/UzS8F8KTitm/n78Xuo
    Feo+Ek8Qe0ZNKrAwkn70vNbXI0CA/CTORNBB7SXGTdZCFIeldNjISgA7x4b57DUIKL6uVB
    3RBPT8m68dqGNkNrSN1fDjJf3BYE/TClf3yWAm7WlJBIrUtvk2x0sqMtSVX/wXQY4N+BDi
    Vwisib2GahJPTXApyCamYX1IuRZBneXa7/LvQUFj/DoLlBOHHdf54j2C4DT7aaeFK8X6wZ
    dXAD6beTr0n5JJbKN5TwkGQJ7/A0eITBTlIkE9oDXG+NYbHwkrNWhEQiYHjVC06nEysY+4
    1x1zofL2+5KdM1Gke6LUVFC7i/R7edGBZ5tEpkQ5Ywb+AN5hXzwqaWc1piHtlnoo3BqDeW
    otWOMSZFbtnl2EWKRc4m2d0HTHl4hKv65OPeVOCVCcDPkIdkeiQDEmxPcGxjrHPxxUjGWP
    QU1X11NXGF1BAHqVEQBgp21K7LwEClG2RgKXacI/1yzmTj5yz9A3EG7CBxtA
X-ME-Proxy: <xmx:mYwRaxOUpnBFNeiaA9-dMlA58TPrNeQo1JNU78FaUn4hdIUeB_RxHA>
    <xmx:mYwRa4ix9X05ETorg0Gj1cEzjXX6rX0c4kH6he0oYVIPO3s0YM_RXg>
    <xmx:mYwRa9ZGXTnLQLRI71M-T4PB_FY_oFGOxcPM_XLspTasUSbsBaugew>
    <xmx:mYwRa0j-Xl6V-POGJp2H27NH77qHkot3a2YHonLQfm8grAsa7ATpDA>
    <xmx:mowRa3cRaUWsunejQWHEPN-5dkmsOEUbTd6WbwvqY-Gmxxpqd_Mfx0gU>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:52 -0500 (EST)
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
Subject: [RFC PATCH v3 4/4] arm: dts: novatek: Add NT98566 EVB 2V3
Date: Thu,  3 Dec 2026 23:34:40 +0800
Message-ID: <55b68a06aae91c224071d28f2bdd7fd43021a5bd.1796311961.git.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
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
