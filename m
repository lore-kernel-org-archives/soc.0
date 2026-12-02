Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228141;
	b=D2ggD2mvFxLkWHLjMnrH4IGrSdbdFDI7d4lwBb0lltl9jC2pd7qxMy1y4w95NHpM/n9W
	 tzquxvKO6wpqWEKsmuCAhuHcQZ0r7seECqC0dsOmKQXsG0tqXuA0phnSlJq4AH9PCU/ca
	 wjLM3MEDVcW8hEly65FRTOHgVS31bXgPHWvSF97WczGjwYEH7eCcxw/TrYZkM9oHa6+SI
	 tDRIzPcToARA51MNiVwpHi8LfN/uMCmD/D7p7Oz+aNA6Wn6m4PaCJNzC5SRmfojTXgT+m
	 19IfQBfdlEaSDfDUzuQFhCutm4RRQC0n+rKFErovRmM639rBFKxET0G8FtyI1Ml7+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228141;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SyPix+tIQAzSnNirt6wRzcXj54K4ujQ+TsXRh7jcDlc=;
	b=z5dTKDCmoFzrCsdzswA9AEfXZrtD9Wlza02Rd9cYc2ONPkzRMw2kG5hz6fhFZ+/mrBVE
	 OjsgSe1RmlW8qhZ4+/85EZ6gOLcK+R9/isyDL9FsX5vjwtyFApaF+DParmCKe5SS5mF1q
	 s26prIrNQOFjTzV9dPaCqxYIxgUdHt34Gmqm8DVzXnHJdhGNUULq4X6LUlSHrEl3OFF9G
	 KRpKAfGVGqQe7KcYKzZ2GBCLZfpJpjbAXzECtvyhe+RvNr6KBI4RN2/eLehZcx4K1nIuM
	 MmlGwdH/Auva45ELqYqKPrfi6W0Xx1DiKGFOvDW+aovTLXAG7CvRQcqtDbkI7gQX1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=HSZVRz5o;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=axb8PdmA;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9F4606A329
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 16:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9F4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=HSZVRz5o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=axb8PdmA
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id 70FDF13801EC
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 11:15:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 11:15:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796228139; x=
	1796231739; bh=SyPix+tIQAzSnNirt6wRzcXj54K4ujQ+TsXRh7jcDlc=; b=H
	SZVRz5oyjNSSqDpkDXb2Oypt/aeAB7Q4TIrwo3V8q376yH7VYhAETlFoWUqahdXk
	eJaM/NafqsTeFScuiF+Pamk+bpgVAL2WLIUetVvwgX0f98F+OFNBN4KEWY/dIPiH
	STtBdAONWQR3PLZTg0FDC6bj1/zV6C99WSTBdq5EIvTfofzHn+ioUVYyYmiGRN1Z
	IHnAFcJZda7wgeWY6j1nFGNVFGXWFz1mB9zILHb1D0gMqKXnrgU65kIGhuLKSQBa
	qDDZRxdJlFU1/klhqEWQ16v25EMP0nki0xwGpbPv3S3OWtfVUbtxlzLYhmU025AG
	Yjt9FQE7WqeVy/blRAvNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796228139; x=1796231739; bh=S
	yPix+tIQAzSnNirt6wRzcXj54K4ujQ+TsXRh7jcDlc=; b=axb8PdmAvGz+ywbz/
	viBUyJzmLaQjcHAS0DWrvVm7O4LX8tJ2m8i+d4n1/3lNqFR2oqvUOiJh1LBNlZcx
	LBc5kuZm7vnYr5FGy4WAZFcm8aXG2IiRp2GR9tr1hjzvA7UVucX8yA7CymkHzzyy
	YLDpd39LNO/EfJ+t8gJITlnoI4FA9RyXpg97fwbxQbwm93pI3g2KABQ7cbVWTfsf
	94PotxSzJ6qYPEnzLic4P4TT6JX42YvVEd2gtjjE9oZJDxJW190KN56HHRiXWy92
	WRmUun4iho4h42AiIovlQWrhPCmqwm29tCEoxIG6663F/4R28Lmr0Z6SHR3lH+rs
	jeXSA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228139; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:VGltLsOM1PQ/J18pFFZzcMm4mN7CKOeCMQad2qdg9gPGuZ1
	3iF340KPKPHPto7uHSxLmLDI0q9cH8gIewNez7K45tCJUynIk6eQwpOz58bZoPE8
	x/iv8gS0qhL7diX5CYiFu3O1OfgAH/TxcGAZufAmd4gABjEhlPjrYlLAvR2UZukk
	NzMxS5bRu9WnfUsfsVPlK+9w+j/5cdLi5zSxFW7uNHtTD8dK/D13DIMFgkNZmT2Y
	CCbbf/t2N/hAqu7pYm0MFWsOi5NSVIp7OwBpi6QzVGpGB/xpPqPezObdy8EcuOyr
	qqAXp2ODQhIf8120z8o7stKwONnzgbD4SUx3oiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hOi3RrO9UycgR4H5x+e1Ru1pTdASk2BYUxIS3Ho5lmU=:rYxJu8AM/FUYuiT2f326ovoRnON6UolAM5Em/YX1DLw=;
X-ME-Sender: <xms:K0QQa12YTqfup_VcwM52DDX7EnugHeI-lWUMAKz8FWGnLZ8Sq_6rpg>
    <xme:K0QQaykNhFpcWv6lktVuuahZF6PXhR1JVzvfBvwFc4BLqOdM6j1P2nHuYINuriDCe
    h6V9gxtoPdnUK_OXUxYvE4_c83Xy11cuHzrU5_2SXrgVPYW6zQv5NVc>
X-ME-Received: <xmr:K0QQaz57wnbbVS0e2pIST6NH117EDzZQW0Gv85kq2_2vvbq6FeELH1rIIZwsFPI>
X-ME-Proxy-Cause: dmFkZTFnKgLQEMaVutU3f4I1eI7GXt4FrgdRLSEQ5a+2eDUHUYuC7F8ysM+xLBth3Hro3F
    C3MZTkOoqZE+LzA5BSpi8/tiB60erZeB+SSvyW77tGLxY2vPdgPiLeIDkIpwvy78zMgfP6
    M0tEqVjYamQH5FBWr0rf36q27XuzsdUZPeLsq4Z3K6hSU/ZlMwb1GsAGQ2q+oqkV4PFpsl
    DchvCDhjfyUBPn3eRx9WFsLJKJRqiGlbZWvTPtkbQiXgQq72I+kMSOsffrFnFBYE2Rss1i
    j1dmBVQYu+SGzlV9uFrhBo1IcnHKY1jBknAmc0BdMYY4syOrjPARHhE6ayVNehR1kBrEnS
    0vcmBFw+g4AR6HhAPz078zkCdRC5aisLIE8kNWgBKuv29qNuczT8/fTBi3m0Lixc/nRNV7
    jqJYiP2JPIp2UY2QXxmXlJxvk4BPuc+z4gjk14ZE3DuqERRijDjwnDV7+iymEZvls0EvjN
    vHchcpmLXrOy7eR71h0XSTQVdRMq1VgwdOrInyjgWKZsKeePH2jjmw6QKHQdhS+hoS40ey
    +ulgZ5zxQw+ZvmrFtotkrWQRn+r6Rmtj+TCONeUQivomQAoxlt5vrhKJXcWvQ49O36xLvd
    MGm7bHEoI2y5B3VKLbIevnFEMwrhn9nXKfk8fRuuXuFJS4BH8DhnRBi5CtzA
X-ME-Proxy: <xmx:K0QQa1l5WroQYFr6Gq5w3rXyQe4hSGeUK0qMObNLeAvqj3o5EJlKRw>
    <xmx:K0QQa-WDhSde_kb5N4gdRjxvkYJEobLRNvxT2jfoSa9muI8pZYtb_w>
    <xmx:K0QQa-TZOpNmAgvv7PZfwon0UAvI8p6as1M8qB3SGBp-wZDuJo-RBQ>
    <xmx:K0QQa7DreO1o6eYH3ZbgN2wLGIvTpJMNYPWw_XxUI0iNpokL5z45LA>
    <xmx:K0QQa85Xppa-BDMyok3xpx1THA9bWVsIq4YDcYeSJEEVu-f4BUFZjl-K>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:15:33 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	alexandre.belloni@bootlin.com,
	linusw@kernel.org,
	fustini@kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: arm: novatek: Add NA51089 SoC
Date: Wed,  2 Dec 2026 16:15:19 +0000
Message-ID: <5a6937ccf3c1e10a1dec7e80347545867b66a3b4.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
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

Describe the NA51089 SoC root compatible.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 .../devicetree/bindings/arm/novatek.yaml      | 27 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++++
 2 files changed, 33 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml

diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documentation/devicetree/bindings/arm/novatek.yaml
new file mode 100644
index 0000000000000..6a50c5d7b10a8
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/novatek.yaml
@@ -0,0 +1,27 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/novatek.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Novatek NA51089 SoC
+
+maintainers:
+  - Evan Zane <evan.zean@fastmail.com>
+
+description:
+  The Novatek NA51089 SoC combines an ARM Cortex-A9 processor with integrated
+  peripheral controllers.
+
+properties:
+  $nodename:
+    const: '/'
+
+  compatible:
+    contains:
+      const: novatek,na51089
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..ab5350eaacc5a 100644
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
