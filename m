Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228121;
	b=I+tDMfD9Y70wrt/3b2jH8TkAJPIBBLPj7xjqqGsinfwoUcJFXObG4lh3ssGXWGvBf25W
	 IhRwnlpKXgXVy3aERk4CXZGeGARbQWMX0r2yuYfwCMny4W2DC1fiVu/LklS2sLCW9c2C/
	 A36zebEW7zPz4R9bqGy8Y/l5FuYIXsQD/L5c/6NLQzO0cVIGSBQiLC/TIznF4GRYR+JdT
	 HJlHabkPzu/WObPBywDiStmmW+OH61u9BGW5wnLSXCN7FSPG/WMm95DcfZ5uCfvb6wwKd
	 O4V1lD4QpVzZ1uI+bfTjhkQnoKrFKHhnOGi2OIR20OQKfYzhPYbpL4XvmoJgkFEEkHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228121;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FdJIbKU7lwjtMjCoxE8EDhzMBp2Ctbin3I49AzPletY=;
	b=YP0p3jVuDTOUzVPvvdMQDjMjgNNibgpOdnniyI0bIbcCrKWDDPaEF+9SYhn1UHBD58lj
	 vzyo6MP6RzkJJCNlJFOft172pa5l0SNn9LZPVLzTjUiIHYHL96VIkd/rX3OexBT62gcpJ
	 6SnnrpX0J0tNE17RaTKbCXtvNcbWBtiQdNe/2tDCP+w7GT6y/zMMHBVLK9TYcr+ZbtyCd
	 AmyjHwN+KXADz7mwCIXM5XNgwmiP+05NO34VNVaoCVaZRUdWg/hBQpwujtemEm3QXS+mX
	 f3KHWQ8im+ImVJi88ULeaBWXlaln7OE75fhd8w37h7jj9dWIA5VVX21Uli/hF9iy80A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=Pk50NtdT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=N3CgrLnt;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CA1606A327
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 16:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CA1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=Pk50NtdT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=N3CgrLnt
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailflow.phl.internal (Postfix) with ESMTP id 6771713801E7
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 11:15:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Wed, 02 Dec 2026 11:15:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796228119; x=1796231719; bh=FdJIbKU7lwjtMjCoxE8ED
	hzMBp2Ctbin3I49AzPletY=; b=Pk50NtdTyL1PFMuPl4ILnewoNA+4ZYVtUQBFE
	8lb2DgKciiLgBGinoqECT0nR9qJMm0W6wZdrL4qT2iturozcxr7XXsDBVCZOIyf8
	cfX94vRYiCyORg0vryZ8gYgFXDhVjLHjtiAz7NuDHxcnBPhYy29r5j4Vzh/Uoz2Q
	BIkrYAlZSJ+HrST0AzscrjnXIdnTvP9pttoimB1WZjITM8yRaq29RGaA4+kQrrMW
	CWuKv2WcctbRTJZTWN3wE0Y9HRffM1iw6TdgF4l1wTgY+A+pq3M7lyeUkfR9nGrz
	0i2wjHnR/sNT6hG1xPnOL+c8dYWdb0SHd1D52hwm3cR3XYrJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796228119; x=1796231719; bh=FdJIbKU7lwjtMjCoxE8EDhzMBp2Ctbin3I4
	9AzPletY=; b=N3CgrLnth+FHn3egIy/DvkO5qfPBi48hNbplt/WyJ2Srs1qDF9g
	x+oFL3b6bCmzDiguZNYfS/aPoBM6QjhuWDGizo3OxpHm1LSLfrjLUzwmoklHVYmh
	u14G9j3M3B0pHunblSsmU+144hFcjOCWAJA74+wUDzempn6xQDvmyBzTNt35y4k4
	AgNpZ3OTER6ez7Eiuq1fimEmLh8fAtBhmzYxi70PdP/l1XpTgdboZheGmtHAkNTe
	H2EkhqrM0/R5UTO3SvfMcWFvV0LYWY1xvgFJphtq8AQQ5WoiDrkh88H6uLdVLIAN
	jrEZTGUQSG6QgPHXgOBIOvB38XaZWmoMcfw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228119; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:AtqPKPUtPYgEU/hgaYJcaha4SkEz0ldIzWGoXdKOSaZwCZM
	qiIjJ0bAQIvU+p2J+SjSC9jlCXgeO67iinxenjaKiIU8fulZT5mXi9ScFKjRE5iP
	kB1hJULvLrdJE7KvfeOt3LMDZAd2u/kjp71own4RPfoLmb/J8huLpx7Y0BTXK0Bv
	9sTRkhhQ0A6gDxOo+mvcu1E5FvhAnjKseJgUaTeCwbS5lSvPTDDIAr+H9TeXZ1Z1
	l+qQviW8tgiRxKYc+R3xcC2GX7+VEZuVRgFoVp/vtxNknf+tOZppVeOHC2mYu2wq
	TjOoRXIXm6EJdrcEcLmjoufT9QbRi12+PpELOJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:012UPXsIfkkw2B0n7NcuAQ9Y8Njhxy62IG2lDuFUF5s=:f6U/h28BLmzUpRvv6QaCJ3S8++IaH7ndv0Dz5Npo3Sk=;
X-ME-Sender: <xms:FkQQa6F9f4754YpS09ErvB1s4Lpb6fhndPzf3qHEL5v8SD46pTLOrg>
    <xme:FkQQax3DAAtKjxXHJ6DJ_1UERE8tHAA2JePu3hefFtOsBh1iM4X18iC6TGnnj0Ffe
    7gpJ5aLxHUp5e9xdU7wS66EYZ7OMctv-alWoWh7pF-yMBRjpGSDIw>
X-ME-Received: <xmr:FkQQayIsRfz204Lb_pn2An5tfRMJSuQBTngpP_h0D1Im2oSgvRyFCJFZa92m_lY>
X-ME-Proxy-Cause: dmFkZTEoh2YH48kBBbvcHsIVEdx3URIaTMXqzdn3sf9aycApeup7eGYE3K6h2gJKSFQZGC
    OHDnosB25EsBnT27XvTtTlD6LhdSekeP4GpKJKAdlPI5xUFUFm9pVSIC7hLtsK7Pg8PEtk
    TiqWPrL3M8deH7RAnp3J73EkfpjNOV8+ST7GJllnvrx19HbnNv/ICusBfzvy5BEd25eMWK
    8RS11Wedx2Am/HiCQek/b58ukMP45LjdfKStGMPXyh5R4U9jM1Z7x9n8I28WcIuaC1y4NG
    Yve5UJ4+NUpWkJ+FxiGtc0Wot1aKFdpe2+x+a3NLTKcQv/iBG+w76/CRzCu/pO9dArQfmT
    00knJ+OLJ8329Vpint6TOXPJp9tw15z0xPctya1Inq6SmkihEkYy6eoNEL5Jnlxi81viQ/
    6x7vN7dWOQKTrcb7YUMU5V+gGYrqF3dYPgEamTIoX1JuDrPMkM2z9AkgnL/ZHvUi195sWR
    5LKRADRQ8Ja0HOK9jLBUyRjk60AwF8zKciEPxu1f6jVYFA/l4E7b7O49t2FbaPWl+Skjyi
    6mMjKovrc7dksHSuPZrCc+oa+FC9PEDKBewpKBoI5qLzrZfVzMHli0iJeG4Y+OUpNMi3xB
    sgOmZkGM5ycxDxhL2ngtszZqkk4fpOt61/VfjmGiLeoqUxAz0MFgciazWKEg
X-ME-Proxy: <xmx:FkQQa22iHMg3ltzI5YAeEk3whBfic4zDA0EUXkKrz7fbyY7KkXI8Mw>
    <xmx:FkQQa2n5iKoOygm-gmqRh2ifyGKsNh3xus6c2aD3nvvhIaPhexPhcg>
    <xmx:FkQQaxh7-ES4owGIcA-mrQufjHdM5ypmUIkMIN4f_5ork8Mq_u79AA>
    <xmx:FkQQa9RG-60VPw8JAWt-vAUSAvUNi7gMKmEAIdrOusHa0aCMBDZZ_Q>
    <xmx:F0QQa2Id2p0_YsKXA4GiteeoAC7uYKs_AiXayRlvwmf1DtL8Y_sLdae9>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:15:13 -0500 (EST)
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
Subject: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
Date: Wed,  2 Dec 2026 16:15:01 +0000
Message-ID: <cover.1796227386.git.evan.zean@fastmail.com>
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

The Novatek NA51089 is a 32-bit Cortex-A9 SoC in the NT9856x family.
This series adds its root compatible, ARM platform selection and a shared
DTSI describing the CPU, PMU, GIC, PL310 cache, global timer and UART0.
A board can enable UART0 using the existing ns16550a driver.

Would you consider taking the shared DTSI before a board DTS is
available upstream, or should the initial series include a board
compatible and a buildable board DTS? The RFC ends at the shared DTSI
and leaves multi_v7_defconfig unchanged.

On v7.4-rc5, the three patches apply with git am. An ARM zImage built
from multi_v7_defconfig with ARCH_NOVATEK and MACH_NA51089 enabled.
The root binding passed dt_binding_check. A temporary DTS that includes
the shared DTSI and enables UART0 compiled with W=1, and dt-validate
reported no diagnostics for the resulting DTB. Hardware boot testing of
this three-patch configuration is still pending.

Assisted-by: Codex:gpt-6

Evan Zane (3):
  dt-bindings: arm: novatek: Add NA51089 SoC
  arm: novatek: Add NA51089 SoC support
  arm: dts: novatek: Add NA51089 SoC

 .../devicetree/bindings/arm/novatek.yaml      | 27 +++++++
 MAINTAINERS                                   | 14 ++++
 arch/arm/Kconfig                              |  2 +
 arch/arm/boot/dts/Makefile                    |  1 +
 arch/arm/boot/dts/novatek/Makefile            |  0
 arch/arm/boot/dts/novatek/na51089.dtsi        | 76 +++++++++++++++++++
 arch/arm/mach-novatek/Kconfig                 | 22 ++++++
 7 files changed, 142 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml
 create mode 100644 arch/arm/boot/dts/novatek/Makefile
 create mode 100644 arch/arm/boot/dts/novatek/na51089.dtsi
 create mode 100644 arch/arm/mach-novatek/Kconfig


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
