Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312199;
	b=UynO9T/HmBtPF4M0HrYUWKF2dWbMzKSWloFmQAOaIROpS91QYolXCWfZKupQdiB1Dxch
	 Sgckq6g5rciYtOgto104jU3e7MZm5qVL5iijJ4oRB+SYUFlQgx26mB+IKTBb9WxTcvRE8
	 hGW6uuINBb2gy63ZMlTyUbFDg+FNLDo2nL7C4+U5f/UEEZMblDR5cVjEfdoYU9Ngjce03
	 2WfsPKaRxAeKAnlIDmNomq6GZfzCyAnDgXSzcX+1asbrAYpMCdnFRHNdfrJ+YSrf+/rSd
	 o9E9z/kk8lhQ7S6Y1TQJ8Xr7WX3Njqd3e8FETDTT3bvAJGn/e3aVzP5W8aoVFbhJ9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312199;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=9yzbdEzQSWCKr2pOqGD3x9Zq9e93j5By5NX5OCwWN+Y=;
	b=OFWwIZK758GcbbMnlT16DclEQo6/ttTWjqDHYsT0yxs9jElNoepA9FazZydWin137pRH
	 3ME6zuiPaAUnSwRsxjyFfQRI13z4PY4IT8mjrM9ImQJnJUquOVoQYb1XgQ3e5UoxDipZF
	 Za8eQSdWm+/gj2zFf4q5uNd7pl9bLtqm0IFpTCxLCIJGfpnIg0gF5++LuN8AUliAwmbWY
	 0JlxYuzwLmdYvFFxc9cpi0+QIcqRv1Gj8HQLwBCYInxJ+qFxmiTvrvYVTO8Nm/9Q08rCw
	 vWuai5o9RTzB9GSYV1hHIWQw53BHCX+aqc3mlv3QzwNKPPwTCQ52PbSwSrupbopNETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=bJHy6iDb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="g/Uusc5w";
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A0A606A32D
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 15:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=bJHy6iDb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=g/Uusc5w
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id C7C2A138036B
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 10:36:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:36:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796312198; x=
	1796315798; bh=9yzbdEzQSWCKr2pOqGD3x9Zq9e93j5By5NX5OCwWN+Y=; b=b
	JHy6iDb2hFDJs0dpnvFwCLd3zopRY7PFI+5OFjveE/AkUrNPbWzVRd1lti2SPtKG
	kXgQFVQm2CHiK2bQ7MZjqwWZZJvhUIDSkL8Sactp9IHMSbNm78AgbmFWhr5knI6A
	u3xx7t7uKk4nBxp5dskApDoHxREnO2/atKXgfyPi5jXWgF9H95LGRxEFLWWkC/Wl
	G5mBu8oQuGNPN0AagOv+kSLzmYrOU3m0CVdK9HYc28PVTLVfPH16u1mKzz/P+kD7
	0DDfBpKBVlbyeki8OKAV8c6fTr9GiE+98MoEz/pRwSxPTvvxs6yhpgR6Fbn+7I09
	dOppTXJ0Kxhj0FYGxElvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796312198; x=1796315798; bh=9
	yzbdEzQSWCKr2pOqGD3x9Zq9e93j5By5NX5OCwWN+Y=; b=g/Uusc5wN4N59ADYM
	3QLKHaYYOqR94puKUj6zivYROl8tl5bJzkPRXcYPeB3kMFzZUpB1UceIfyC1Zu2u
	V8ZRjB0DfvsjY48gTC1YzWN8naFIrkzKK2ITXkCB6IMNmnRZ3VfkTkQSqikk7kEZ
	jatBfq2p2coqatsNInx9DkXEg/3+TdU8FaOsMfauxQ7p4O+gjyiwvu87asb2pAaE
	qdQiM/agpcGxcxkiKTpuCRIVsg3M8y1w63DywJ6kzL8lLuu6tXfX0LWT2QpvD9as
	ecRRfwAaRL8f0+A65d5JxmW6ihIKq3XSLDKjwCSq6gjmwxPeLr3UQ7i4W/uvhGYG
	6t2NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312198; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:Xz3t8+rhpE85MsjSJIR1rfsydnJ/aKf2i9c8pPsmDPf3y7v
	5OC6lddit/GMOUluu+kmlm08u/Wn9VdgsBjBDPL8uLnlhzNcffH08vpmWuERfEBw
	79lr/BjuzbcWllf8eJfHHvHNHUtuVU/ENodpy4quwRDBYa4wuB+dyLiNJ+1PNoG4
	ZVf4OqrD7A9Tprobto4E7U7iiNQ13sDJZj1dBmcnpZa4+Kshd87zGaeaR8ud6nGs
	UPj20lK7/uTTqkRsBlhhxE5yoJQ/r61pExTorwZPe1OBpySiWgJrE3YZKCDx7vBe
	BRyuNr7Hi//PvcDjfwA7cSxr6TiRrQVRL/peX6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:a37hPgiGwDBuxzIj9cX0VLdJcgrq7Jj/86tAQkdiGr8=:0PcTM8j0PDwRvBvKdG4GZ4vLVPkoJ1lRIdqrzibjs3Q=;
X-ME-Sender: <xms:howRa2PhJ-bRD8REeavMPOAzzHgx7IxGjIiPMx18A81i97lN3yXBKw>
    <xme:howRa6IwPqV8CU79m3jeFjsCiBdhMI9Er5euLmCyzOhNN9oMZNHrzWbZyuPV-QOU_
    qZh_x2LQDzXwkqz0g_oOja2yIr06WsM46GmpDnNJYgx8IwdbWq_hpF0>
X-ME-Received: <xmr:howRawrJ7quCmzhhfuKBxXAgFrg-COe5lBQZ758_uO9faJakA3Csp3RW7to>
X-ME-Proxy-Cause: dmFkZTFjpt4SxzZwNhSNxN21u/m3TgHvIm1pi4ifyXVxq5zgGW5PYhpUaV7Zh+TA4jfyZY
    U0ReAyMbAHg5+4vVTWkTyR+LCfzDoeJ3QkhVoU0z+2JVXkrDXtIJdz+FTwXhV2v+lK0Feh
    V36gcD7GN9N4QGCdZvYk9fcryRur5IOKVro7EO3/J8/PuwH2pPUef/Cbkt5LotdBW0jt6S
    sJFH4V+lEzrKbBqCCUzADBxZYlV2M5ZHdiFjYkEzPIa5Q21hk76/3LTZptz46OAwXZ2LJn
    YntmSMzEfucj5JQPkRQYSa2P/N3nGbf2ZBlVPaw1LWo6PmpMaSllna45MYdFt1D73IGWbE
    0v0PV8Nc2EA1ZV6ElZpeQbXnZno74f+4htQaaSNkQ9E0X0l48288dXlHlJMBtUbh0uu/yy
    XEv77UeHE3GECjd6q8oqOft+5esiw6uRszEOO1fFwCBfowch3peIfYNyE5HtFlHDf7wCz8
    wD27s/2DC+66K92vvh/IsMBQW2rrncW6HkxBndY5UzZP6lsYYosXNFUgQc7AmcIOOmTIeG
    +ux1Xp+qOU5jdIYDF7LDjcnld0plFAhwaO5NSzxpTm/abQquBf2SqyuADTXdPyT9+c/3Zg
    EFHSX/5uiHxfrLuH7Reg+0WETtDXLVbPFAGpr3ijbfF4/m+Fa+5TlZlvYrYQ
X-ME-Proxy: <xmx:howRa2PUoFyXFBQnRyA0FWBY0rvefDg4mz71iGRRVcanSDR07dnNhw>
    <xmx:howRa5jzCndv5ZAcOx_XuHCx1Ve7VfWSGFM6qQ4gvNLnaL7agirBxw>
    <xmx:howRa6bHhCepwTGjL8nTNDmExsn22Pl3Zfw_iV0jsJif0nrTqpHoRw>
    <xmx:howRa9i2q2Ksve2ru1K3YrkjOe3ORiqX48hpLUIiyueADLpWefDFcw>
    <xmx:howRa3tTvNehp_kE-K1zEA_xzyviGkMRJlz9W8nxFoiE1-GO8vi1x3hv>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:33 -0500 (EST)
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
Subject: [RFC PATCH v3 1/4] dt-bindings: arm: novatek: Document NT98566 EVB 2V3
Date: Thu,  3 Dec 2026 23:34:37 +0800
Message-ID: <1bddaa2068c2007c09709ad3cdfa73344da52e9e.1796311961.git.evan.zean@fastmail.com>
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

The EVB root node lists "novatek,nt98566-evb-2v3" followed by the SoC
compatible "novatek,nt98566".

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 .../devicetree/bindings/arm/novatek.yaml      | 28 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml

diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documentation/devicetree/bindings/arm/novatek.yaml
new file mode 100644
index 000000000000..c9928f051c06
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/novatek.yaml
@@ -0,0 +1,28 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/novatek.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Novatek ARM platforms
+
+maintainers:
+  - Evan Zane <evan.zean@fastmail.com>
+
+description:
+  The Novatek NT98560, NT98562 and NT98566 SoCs combine an ARM Cortex-A9
+  processor with integrated peripheral controllers.
+
+properties:
+  $nodename:
+    const: '/'
+
+  compatible:
+    items:
+      - const: novatek,nt98566-evb-2v3
+      - const: novatek,nt98566
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..ab5350eaacc5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3369,6 +3369,12 @@ F:	drivers/rtc/rtc-ab8500.c
 F:	drivers/rtc/rtc-pl031.c
 F:	drivers/soc/ux500/
 
+ARM/NOVATEK SOC SUPPORT
+M:	Evan Zane <evan.zean@fastmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/novatek.yaml
+
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
 M:	Shan-Chun Hung <schung@nuvoton.com>
