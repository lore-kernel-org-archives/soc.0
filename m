Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674391;
	b=VlMweG7jdrLSUj5K5oH8ZPFbb2aCi62GsjYRc+KF7lYWKANm4+mMK07hxH7H6/mE2H4S
	 Pj8/Y31dP8LE3SJQFoSIky6eTy/rhUoTUcJODCtf38BVMXVrVnrAQx9XCmvrGC03mKDtV
	 hc00zktVtDEWII4PUYg649IX8cuLVSWG5FF85wfDjhbFyBgwv/Q9RA/lFnov13LUKmCMg
	 UDBNb5Ilr5f3pf8X8Et7ip8wWo5tAewQzLyv2n6FoMMPXPdZ1SHlVNexLq8irvi4FeZNH
	 W/VL/uqp0GP09+yVloigwJral3H5hPpBaTmnNkQVcwUnBOidghFxNQwexetEZ92Y6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
	b=S6dpceAVCXq+sLmIfHc4xxqQY3C9BXdNr/VQX1hfNwDyKeQJ0aAXUoTfk1Atsi3CRFVZ
	 04gGd4eeAcJ/D/bRjKGkNFs7Bu8U66DwC4PsaLpXc6A0QLJmcx2nA2i3kAQBbXSS+6ynp
	 9pDHrOqlrvXMW9vyF4KuaIRPbuXfPrw7rfmhfJur2NSrZ5o+pUyK6hqPVBnCL4idl5PDn
	 RzbQioZmSCHtInCPF841XgJW3mzSPzllkeXRuzNYgaCoRrS/CpFMcmJ7DTpWJkSrBQ6tK
	 EsXFxUZoSnX5AI9QnG0/0ZH3R/7Nnm6mIzrc5qfHD8oF5hGQOkkwGTJ4XgE029gnxQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=inZo0+0M;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FC1606A333
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45FC1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=inZo0+0M
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0458cc9easo37956505ad.3
        for <soc@lists.linux.dev>; Mon, 07 Dec 2026 12:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674391; x=1797279191; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
        b=inZo0+0M/EenthJlZONEtnwwst+CiOaggr7+r8UJK2MHcSqnBaYvbYTR1th4YcE/Jy
         xdhgg9GUowiTFCFoXjnzie02G4rF4XDXdu1k05vExom+oJUh2fDRUUvsGLtMgPubHn/T
         rvt69n8QVxhHgt+YB823903KSGKOG7SoVEmRpu4sbdOEAnbdQ3shX+pqOoBLmQS+EYYa
         dWsv5OqpCDnwVmSIqQonv5kl6eS1N35gGq4qbzqUCxTt27fwf6Pao/B8rB4vu0Tp6xpt
         te/HH89T2pzj/m6lMnXt9WYzmcfJQvrjUakYwZq4iEmPa30JiQlw1axsXVqrrpGwGEcq
         zs2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674391; x=1797279191;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
        b=AfeuGuJcgfW0aLG+PhYy+498YjlHJwhvW2W3pJPj1WXFP2k3WIy7BTTqMEy6XMLZc4
         abVZpv41BFI49vGY2vgZ3qkcLwYcmj9mtNo54nZLjq4QGN6waX1YxsYVYeE4KuUE/vxW
         IAw5ZjAvg3JLc9jCcCLIUIyIwe7YmL26+/bBMWYGKiQewozSmlxXKaFwH1aSyu2cei4z
         kOAEI9zlb9fX9MlOQOfm/7pM5ZqONwfzdyLkmIjOW2jDCBn1ZJVVMPa2CeEde5EdvcCG
         5Id59L1mjx7QmVNAfQ5eS2ekRdQn3x8LdInT06uscm9LwDk70lma8yN1IHqJRAZ3rKKb
         a/Fg==
X-Gm-Message-State: AB4q+uH3SbVe5g1LokaBSnlL64NOocw6dXo48/MbsXt8KjHQMxXcgHQe
	+uTWGwuYU/uojVZKYIo2DpDyj0Wwtyr3+EEd/8otZXZibfoJPR+F7kTqGudi6Dj28rNXA/W9Igx
	Uaxm+obA=
X-Gm-Gg: AZFdTZeLkoYqtqkMfih8F7Bxh2PfTrJILAuIZ+oOSc8fG8tdeMeoAb7c9Lo51F0b5PM
	fhTq/n05tWEjL+1gUVlsbtJ2XGH1eSHf5R0kDv7BYVjTGCbnk9OX40wVjb7SRT6GlJnPZRmr/Eo
	oIhX6LK8dLtNxFjWfL8tuwaQKCEnzX1LC1Lr37AvJS2HV7N3WUrEOIh6X9khAzQBf4a9PspmbIA
	w6j7kJdbcewpX9suUJJUs/T//dRyPjkNMjBFsM5KNmEvj4Xz1THL6MToh3AiJFzyQVuOIIlao8w
	OS4etWtrPF2ViNIlyA7CxjnbdSwJlh8rio0GzRjOjcmBPYMMExF15sMxE9KY63ZyGBVm8ADJfqi
	8Hv9epXQAjOz1RDcFL4aAcpHExTxvEK4qulTOWg0IDfUqjFJ5iX+tylwkgPHDdGJ46808Zuanco
	aA1047cYCsRY2QzaZfO0HSBPq4EwET3q9KwqdEz4pVBEr1UQUId6mYqptYbUr+XnE1bJLpXgRkr
	pDQzplF/tnQ9lZb32ad2PaT2In/h3FPIBUtZoal0KqSMZHBQJZko1JqKsT2efK2Iw0xe13v29zK
	tROzC3DGScsPCiYMIYaJYuOcrA==
X-Received: by 2002:a17:903:11c8:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f1b9d1509bmr113953705ad.0.1796674390681;
        Mon, 07 Dec 2026 12:13:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b78fab9fsm55375985ad.15.2026.12.07.12.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] ARM: soc: omap updates for v7.5
Date: Mon, 07 Dec 2026 12:13:09 -0800
Message-ID: <7h1p7sonmy.fsf@baylibre.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/soc-signed

for you to fetch changes up to 7b5fc58bf4305c7d01cfcf559deeba07614f2696:

  ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2) (2026-12-04 10:37:50 -0800)

----------------------------------------------------------------
ARM: omap: soc updates for v7.5
- fix reference leaks
- suspend/resume fixes
- misc fixes and cleanups

----------------------------------------------------------------
Andreas Kemnade (4):
      ARM: omap: cpuidle34xx: balance cpu_pm_enter/exit()
      ARM: omap: cpuidle34xx: Constify state info
      ARM: omap: omap_hwmod: do not WARN() on missing nodes for hwmods
      ARM: OMAP2+: fix omap_device with noirq_suspend

Ettore Chimenti (1):
      ARM: OMAP2+: ti81xx: use non-scalable voltage domains

Haoxiang Li (1):
      ARM: OMAP2+: Fix a reference leak bug in omap_hwmod_fix_mpu_rt_idx()

Kevin Hilman (TI) (1):
      ARM: OMAP2+: pm34xx: add NEON wakeup dependency before clockdomain idle

Pengpeng Hou (1):
      ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)

Thomas Fourier (1):
      ARM: omap1: Fix request_irq() leak

Yuho Choi (1):
      ARM: OMAP2+: Fix CPCAP node reference leaks

 arch/arm/mach-omap1/omap-dma.c                | 17 +++--------------
 arch/arm/mach-omap2/cpuidle34xx.c             | 11 +++++------
 arch/arm/mach-omap2/display.c                 |  2 +-
 arch/arm/mach-omap2/omap_device.c             |  2 +-
 arch/arm/mach-omap2/omap_hwmod.c              |  7 +++++--
 arch/arm/mach-omap2/omap_twl.c                | 10 ++++++++--
 arch/arm/mach-omap2/pm34xx.c                  | 20 ++++++++++++++------
 arch/arm/mach-omap2/pmic-cpcap.c              | 11 +++++++++--
 arch/arm/mach-omap2/voltagedomains3xxx_data.c |  2 +-
 9 files changed, 47 insertions(+), 35 deletions(-)
