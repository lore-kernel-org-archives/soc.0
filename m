Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674387;
	b=3dY8RrdlgskrsUic3GGa7SySkp5i9UfQ/KPUMLExqD/hEVBRIhxT5TBIHCdS/1Vr2ehf
	 bmyRjxgEtYoCgHTD2Qv8n4kTsOnlspRoiOzqgFXrFl3OdyK3IK3pkcCm1XgqrMXpfZegV
	 C6oAV4SSv53NvbGH/q+JZAfP7Rq85X0cNUGYemmlO1xQe3rRhBC+UfJOudA46i6RQj8Wb
	 XfxQlcJSGstVOYtOWFxxhj2TLxmI0LDf/XTLR/mLq6aKeElB21mZo2US9OSP9QCLJYAxc
	 lw0X292iLr88f5VIslt2fZ0H+oS5MrOP4XHc7HXIg6iTXpwZWELz6XLHw1ZlIfaoiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
	b=FJPRDRRVNwbrEyvVv+4TMLPKADYueKteSn6MBrwWuj9wD9duw1yZFPKWrCzj7qr9rkQU
	 Xf/s29V13pEVuwkUtmJXchm0e/7dcrmZTQd+XUV1LTiNZuFZoIcwgmgKZ5kirQNzubCK2
	 trsypvjb/UG8tgiyoHWbJNfwrGPvOiaIF2Q3eCXsIBdtmPi2BFe49ZuRtOrhC9VF0qZ9R
	 FyYdjtt0UaELMN0aZkrJCoI1ZGAh789fpFeTCpIhLiGsy5EDu1BYBV6c4yIIK8dgaxMVz
	 8E9FXSNG9+4V+f9+LBkNk9N2tyCVHTr+kqWRLii5kmrUoMxgAitT5rlEg11sl9zzMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jC9SPZ82;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3695606A32D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 20:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3695606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jC9SPZ82
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso886594b3a.2
        for <soc@lists.linux.dev>; Mon, 07 Dec 2026 12:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674386; x=1797279186; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
        b=jC9SPZ82t8iqqdCTPHI0j31KEjwh2Kv76ZL+RGNNsuSp3VD/WlLi4ikitKvBw7DiuM
         iM6oxKxSclRJ9driJbWCifJo0RXxvjsDebE6e9+CZ4BHDrdKt4hqaY8in3IQeAEFBugU
         5V26Xulaz9iwL2Wz1DG9gxy30XbGFEJCr1vLPfakcs5EvX9wV96g+GJGVgVESs6KGcBM
         0SLq31Xi7hyN6Xrxegxq6nl2cqsO3P9YBESSCeUerLfzhBDN/TPgvJ3bOTZ9/86wtFkV
         5hEfO+iS1FQuVuij1ggtLkM7wbynasUOo3iZvBTKEvTe/vo8R0pKRcOMPZE53d1y5jTZ
         5MDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674386; x=1797279186;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
        b=Fvjf47kMJprVIHUUJDnXO1kOlXMeSloPQuJK/lRILbDS9Sw5bcACHihglKvMDR7Vux
         8ZIjlp7T4pDC4dLlkEoPNEztsn6pX1MwNDoM5UVCeqG3IvGL/iOg+0IPxP6AqtGT9d9t
         b5FrLH4XJ5+kL+sTIi9ukYZVtd/2xQLxdPHTLUS3z1dTeDonv/VgS5I7B1GyDjgLSz5y
         ICfpMbmciFuArQzcNFBQlx3uKMZpfnBecod0mI3X/p7ITGA0w84Rk7D+Nv7iG2gFyl2A
         ++cgQbljhLJ/AYvayKofxJiGFxG9qKZhpTkc7ffPa2w7adaOdBMJmUtFnVyRaqRcH2F2
         VETg==
X-Gm-Message-State: AB4q+uGsm9zcMWj87e6VaXc2ZGKBK+ofBiQc7WtsKzJz1OKENEMhJsBb
	oZYTO2nPo+vgo2rn5An4n9dnv9On9wJfdVR5Qlaeb7PPF5oFbd2aiQJUxF+qMSgmLFV8XlPjjU0
	Cw/S3tT8=
X-Gm-Gg: AZFdTZfHcwavqL+Yiml7diq5Ko6wOqPSqE7qDV1REWUxRPVQIG6VgERbk/uiN7+RdCr
	P+ezDYL4TMz8LNYz/wNPYAR7KDnG4oMDf7fdc5WCJk642pJ64A9VUKSBfTE2CBDYorDWeZDEBFL
	GilvEdfDmCiu2xL5zzpfjZKauAN9rijeBz07qBJcUXvjprMdvAoDvZU5dN7hYP9lAISfdnFfzjC
	xNjjrkLyVuXN/kBOrVoM34wydkO0QuPruFvrXcMR5Yqw6upba/lSuiKhCBiZ8KO3sLHVi/vrMYl
	+U/F8GrBRCM9QpwYkPEN9SrqVNn7UJGVrMrCTvwa+deDxdnNQ6aWWp7Q9B4KCg5WMBcijSwv5o2
	A0a2PyzscZBYwCSYqdnQcFlonSQxYCQ/N1M9GRHxXKnX0AUge6xp6B7OS9PrICBeystpB5YEFkE
	UfYeAIVR2xIPKVKpYZlcbx8UgGc64/H43+DTho4HXyHx9sOrzb2NSqRaQKdC+11XTWAOXhE4Tx7
	pBRiFmdOGPyjikWkfB+DePaTUHrNkthscQyyc6ZwRtwWRcrWgPHgEY9ZjnKWeaDrERyXCioDtpA
	IJiRI42xSK5KixLNNSvXewA2HA==
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10236804a91.2.1796674385916;
        Mon, 07 Dec 2026 12:13:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b84f5f7075sm27142a91.1.2026.12.07.12.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:05 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] ARM: dts: ti/omap updates for v7.5
Date: Mon, 07 Dec 2026 12:13:04 -0800
Message-ID: <7h33s8onn3.fsf@baylibre.com>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/dt-signed

for you to fetch changes up to 5e299f153a87c8bce75f29f3e6773c5f52c3d345:

  ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor (2026-12-02 16:18:29 -0800)

----------------------------------------------------------------
ARM: dts: ti/omap updates for v7.5
- more conversions to DT schema
- updates for dm816x (incl. removal of the related ti816x hwmod data)
- new board: BBB RevD
- misc fixes

----------------------------------------------------------------
Andreas Kemnade (1):
      ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor

Andrew Goodbody (5):
      ARM: dts: omap: dm816x: Fix pinctrl range
      ARM: dts: omap: dm816x: refactor and align MMC node
      ARM: dts: omap: dm816x: Update USB node
      ARM: OMAP2+: ti816x: Remove hwmod code for USB
      ARM: dts: omap: dm8168-evm: Correct SD card pinmux

Bastien Curutchet (1):
      ARM: dts: ti: var-som-om44: add local-mac-address property

Bhargav Joshi (3):
      ARM: dts: omap36xx: Add unit address to ABB regulator node
      dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema

Christopher Obbard (1):
      ARM: dts: omap: dm8168-evm: enable MUSB multipoint support

Ettore Chimenti (3):
      ARM: dts: omap: dm816x: Add specific pinctrl config defines
      ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      ARM: OMAP2+: ti816x: Remove mmc1 hwmod

Krzysztof Kozlowski (1):
      ARM: dts: ti: omap: espresso-common: Fix magnetometer interrupts

Robert Nelson (3):
      dt-bindings: omap: Add BeagleBone Black RevD
      arm: dts: omap: Add support for BeagleBone Black RevD
      arm: dts: ti: Enable overlays for BeagleBone Black RevD

 .../devicetree/bindings/arm/omap/l3-noc.txt        |  23 ---
 Documentation/devicetree/bindings/arm/ti/omap.yaml |   1 +
 .../devicetree/bindings/bus/ti,omap-l3-noc.yaml    |  71 ++++++++
 .../devicetree/bindings/bus/ti,omap3-l3-smx.yaml   |  68 ++++++++
 arch/arm/boot/dts/ti/omap/Makefile                 |   2 +
 .../dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi     | 184 +++++++++++++++++++++
 .../arm/boot/dts/ti/omap/am335x-boneblack-revd.dts | 166 +++++++++++++++++++
 arch/arm/boot/dts/ti/omap/dm8168-evm.dts           |  17 +-
 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h         |  20 +++
 arch/arm/boot/dts/ti/omap/dm816x.dtsi              |  78 ++++++---
 arch/arm/boot/dts/ti/omap/omap36xx.dtsi            |   2 +-
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts  |   6 +
 .../dts/ti/omap/omap4-samsung-espresso-common.dtsi |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-var-som-om44.dtsi  |   6 +
 arch/arm/mach-omap2/omap_hwmod_81xx_data.c         |  46 ------
 15 files changed, 587 insertions(+), 106 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/arm/omap/l3-noc.txt
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap-l3-noc.yaml
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap3-l3-smx.yaml
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-revd.dts
 create mode 100644 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h
