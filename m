Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946638;
	b=5JhmmHfIO8Krl3y5OKe2UWrdc5Ow34l49Yh0RBt50MPX2xAPbK8v1kYyqpGkQPdA8Ga1
	 RXaMyJtU6Ryp+vM1lohIZt/aiy6ecdlxTTL8hSxdq0CyN4AHa8j3YzbmsgmTy+Fp0yqgb
	 bJ4d1OCUPd9mTL+zGCxAKK82KX3Qg0h+w/kk8AVfJ8tR8WiQL5dyrRo0rkK+1THvn3bKt
	 47DCL0ab1vFroAqee9gAc90RUfsY8MFgOpva7f7YuShFNk5vSblyOHK1KiMn/zvhyIgcQ
	 2Mxgimb83hWU++viS2tX/bu46sOiMXnXheqcA0qn3vsUP+WKx/hLq5+y0QN1FT/VhiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946638;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:DKIM-Signature:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=;
	b=Q/+QrHkgz/5hq61GFD83a+IlAiE0/WGJpYCbJVdAP5ktzM5eyqyV387SB6uKQZXUoi8i
	 FuOl8VWTwca5cBFYZiq8oNVD8xV8Vay9S9OWZaeAHxeZ2zgop1LyRhw+upYTRinZuD/XR
	 gNWLHkggOO3rJnaAxm76AZVWBBQc4WPiWgHxuRpNmTqNIoKgmPWJ4uMqKbBYRuM/xKAEn
	 N0BpD4ZVHHGuaMAMB6vAvTsXRwxMnUcP/4aVwsSbJwHilIBHh2CSLsznSbfvZMD1yAv6z
	 UcbVst8NG3QLrkh+G0dSzVZy1trUwHNlcn5dSkZySp+FmdunLxhga4XNBlGEKVriObw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONegxzLR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ACB606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONegxzLR
Received: by smtp.kernel.org (Postfix)
	id DBCD11F00936; Thu, 10 Dec 2026 23:50:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946637;
	b=gFY3yscme3QaIOPJpRoI49QzYDWvnzkwqtKL1eJ7dbGCrUMrnpX0tgOENreyd332srnT
	 5d5eO0o+DOuqv26J+NQfubkxGuWdcPtYGrMYeBMnYulnoWuTf2fdYyzLkweYKwuLuAox8
	 m2RLmKUsdPm8rL8VD0e5qqAd/TWXmVaophNFdsjkSTnCt3xaToID/Oy28XvOzUepfIkho
	 A4zQXlKlUDsPlAteYBDS/eKkASZza4BayG73+uaM8p7XLWE9trrK2m7MwlKTTgwrTVq3q
	 7SNtLwDPf8cxMBQb3Z45xNS5upqnFRXMBhyKPNdosVgrZO+thgGit5BI5ftZniVIIUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946637;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=;
	b=QQ7j8v1r6sMiqegdjxo9JlIEwXwCxryggMv9v9fLrCrx6zZGYwXqkjd6QB9GhL6rUNMn
	 2EfJxu0BLCIsUn7Kq38JBAgHpGf7asVx0bI3GWOLq5WZFGUGbSdBjAg/rWrXtjkfrLPxk
	 yeVnUQkfYNy1hUxVbkVaLIcT2rzbOnhG7BIXLGUULcGEEk5IGJd9ItGsWxSMFeTWUzyOd
	 sY95DscxXfJj9e2VHKRIfCpy0q05k5OWMgEv57P0rPigaQwtLK53udU7MSuyU97+Be1YV
	 tFkSk8J8E1DQKC4aFwXal24Zfn4MkgKhEaACwy0a/xwUtIJydEv1S9B/CWO/5fzaGxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONegxzLR;
	dmarc=fail header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 053B21F0092B
	for <soc@kernel.org>; Thu, 10 Dec 2026 23:50:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONegxzLR
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 053B21F0092B
Authentication-Results: smtp.kernel.org; dmarc=fail (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f0414c1062so409745ad.2
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946636; x=1797551436;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=;
        b=TatnAe0YnOpLsJ8TaWuVWi3mMHiJ3nQsLm8B00mdvxqU6LBJXS9VKV7NSdl1QZWDEQ
         TCG757ENY/BbwmOHdrJI/E4n2X2Zd2pJwzAGHH9QP5pzQpyHJxzRmHzHiUnIDUTuEQ2Z
         rw/g1YoeGEBjSmeMTWce+rhz7WNfIhjOlrzaxrAQSFesJpAD/0iJkbB2Q8iyPh+vnePF
         eb9aUgt2cJ4A72pV8W4CGKQ7iZHMb2qrugp2CiEMupq5Rya05R4rwMMv63LcI2FDMA1j
         cUlNrZ+YDTgfoyWMlP64K+xjU7x1lw4+B34FCMuDlVSEa2KV8pmpKKKSFRFGQzLUceBi
         E1IA==
X-Gm-Message-State: AB4q+uEPVGsvH9aMRyuhLdDyn1XQz4GvH31U7aPwij+eIMAlm26Q6ONf
	XPBhyWDjsyPhAUtzcCoPh7xKfS4lmMsBT/ux7pJd8gsTHpIBE4cldvt14AUcQDtDAd6C7L7kfGq
	1o6HTrwuFEL0bv60KcxK7erlroiTD7E4Iz6NvGmCB+CGYGKb+ykCXJpROj1z3FMdTm+sgHnIT7F
	Y4JHQtf5/KGoxuykUuEG/9aDgBOPTxICWKqT4ysV5fR5OyVQhUcu2Ay/e8opjpF9hvjJSnIN3N1
	G+8ng==
X-Gm-Gg: AZFdTZe6v2CSxjtE3ec6Msv2ALC58pgViwFCk7cRk6bQg92Wm7n7wOtahfihtbpu7Hu
	uJl4xwwNrsFNMhT/OmE9n4vf1hzghR3ztpKJ3mWaS2iaThSztqPk5YNigXggvyEmMGVNkP9uf/9
	1qmDTpNnCSjLI53TTJIBE3nvDm1jPFqSYTAlSYcFU1iPK+W2Xx0CtSYk3wzrJpK5dqEKoa/DPcP
	nz9fy71snadOaoLx+IXU2lKqPKxUIKRbt/w8pyifa1bZk6k4/JfhJfBB9kdLtD6vHPbgvWk89B2
	YDRx/pz8ov7iu3LJj6KZin7m5g4tJXz4yA6NmswdQDaFnhKEif6lHIvZ3TundgjT6klVK7ycVw0
	mVYKhDfCnYQDmUVeRvA7hBP2ZkPBhztDUO3WQCQVCJFn+sPoQsu30Ly3rjHcIB3+A
X-Received: by 2002:a17:90a:ec8b:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b8ba6d5380mr418802a91.14.1796946636229;
        Thu, 10 Dec 2026 15:50:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b926d396sm171901a91.1.2026.12.10.15.50.35
        for <soc@kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso1120761cf.1
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946635; x=1797551435; darn=kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=;
        b=ONegxzLRFJe2FWK6ow2Ha9nj0oGtn/SYT3pSvUA2+yDdh9NGNVQM6o7zPEjK75NqKn
         oKg6J6elaCXIx1FMS2O4+0YRVoqpC6VHOxZPFOKzrmVvY9O6748WpkN1SE1uVRkHkJSY
         rCVdcrg7+9HhdB7iOIxbKhzeyM1PONw+MuEqc=
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr20562231cf.31.1796946634780;
        Thu, 10 Dec 2026 15:50:34 -0800 (PST)
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr20561751cf.31.1796946633999;
        Thu, 10 Dec 2026 15:50:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:32 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Kry=C5=A1tof=20=C4=8Cern=C3=BD?= <cleverline1mc@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Andrea della Porta <andrea.porta@suse.com>,
	Artem Novak <artem122novak@gmail.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 2/5] Broadcom devicetree changes for 7.5
Date: Thu, 10 Dec 2026 15:50:17 -0800
Message-ID: <20261210235020.1277655-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/devicetree

for you to fetch changes up to 13d835fc8c6eeaf5a8624527428147dddb155cfb:

  ARM: dts: BCM5301X: enable gmac0 alongside gmac2 (2026-12-09 12:27:25 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM-based SoC Device Tree changes
for 7.5, please pull the following:

- Krzysztof corrects the indentation in the bcm7445 DTS file

- Rosen continues providing fixes and enhancements for the BCM5301X
  family: enabling and using gmac2 as the CPU port, specifying the
  switch and adding NVRAM nodes (for MAC addresses) on a large number of
  boards, adding Wi-Fi/LAN WMAC definitions for the EA9200, fixing USB3
  on the EA6300, adding missing phy-mode and fixed-link properties for
  DSA/switch ports, and renaming bus nodes

- Artem replaces the deprecated LED fragments on the Raspberry Pi Model
  B and Zero and removes a redundant CM1 LED node

- Kryštof adds the DMA channels to the BCM2711 spi0, i2s and sdhost
  nodes along with the corresponding SPI binding update

- Peter adds the RTC wakeup/alias and the EMC2301 fan controller to the
  CM4 IO board

- Gregor adds the reboot modes to the BCM2835 firmware node

- I enable SATA on the BCM958625HR board, make its SATA DMA noncoherent
  and add the NSP SATA IDM registers

----------------------------------------------------------------
Artem Novak (3):
      ARM: dts: bcm2835: remove redundant CM1 LED node
      ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Zero
      ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Model B

Florian Fainelli (3):
      ARM: dts: broadcom: Add the NSP SATA IDM registers
      ARM: dts: broadcom: Use noncoherent SATA DMA on BCM958625HR
      ARM: dts: broadcom: Enable SATA on BCM958625HR

Gregor Herburger (1):
      arm: dts: broadcom: bcm2835: Add reboot modes to firmware node

Kryštof Černý (4):
      spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names
      ARM: dts: broadcom: bcm2711: Add DMA to spi0
      ARM: dts: broadcom: bcm2711: Add DMA to i2s
      ARM: dts: broadcom: bcm2711: Add DMA to sdhost

Krzysztof Kozlowski (1):
      ARM: dts: broadcom: bcm7445: Correct indentation

Peter Robinson (2):
      arm: dts: bcm2711: Add wakeup and alias to cm4 rtc
      arm: dts: bcm2711: Add emc2301 to the CM4 IO board

Rosen Penev (44):
      ARM: dts: BCM5301X: EA6300: fix USB3
      ARM: dts: BCM5301X: R8000 add NVRAM with MAC address for WAN port
      ARM: dts: BCM5301X: AC9: set WAN MAC from nvram
      ARM: dts: BCM5301X: DIR-890L: set WAN MAC from nvram
      ARM: dts: BCM5301X: SR400AC: set WAN MAC from nvram
      ARM: dts: BCM5301X: Add missing phy-mode and fixed-link to DSA switch ports
      ARM: dts: BCM5301X: EA9200: add Wi-Fi definitions
      ARM: dts: BCM5301X: panamera: add phy-mode to switch
      ARM: dts: BCM53573: add phy-mode and fixed-link
      ARM: dts: BCM53573: Rename mpcore node to mpcore-bus
      ARM: dts: BCM5301X: panamera: remove reset-names
      ARM: dts: BCM5301X: EA9200: add LAN WMAC
      ARM: dts: broadcom: rename pl330 DMA nodes to dma-controller
      ARM: dts: NSP: MX6X: use qca8337 internal PHYs
      ARM: dts: BCM5301X: AC87U: specify switch
      ARM: dts: BCM5301X: R7000: add nvram node
      ARM: dts: BCM5301X: N18U: add nvram node
      ARM: dts: BCM5301X: AC68U: add nvram node
      ARM: dts: BCM5301X: AC56U: add nvram node
      ARM: dts: BCM5301X: AC56U: specify switch
      ARM: dts: BCM5301X: AC68U: specify switch
      ARM: dts: BCM5301X: N18U: specify switch
      ARM: dts: BCM5301X: R7000: specify switch
      ARM: dts: BCM5301X: EA6300: set gmac2 MAC address from nvram
      ARM: dts: BCM5301X: EA6300: specify switch
      ARM: dts: BCM5301X: phicomm-k3: add nvram node
      ARM: dts: BCM5301X: phicomm-k3: specify switch
      ARM: dts: BCM5301X: R6300 v2: add nvram node
      ARM: dts: BCM5301X: R6300 v2: specify switch
      ARM: dts: BCM5301X: EA6500 v2: add nvram node
      ARM: dts: BCM5301X: EA6500 v2: specify switch
      ARM: dts: BCM5301X: R8500: add nvram node
      ARM: dts: BCM5301X: R8500: specify switch
      ARM: dts: BCM5301X: WZR-900DHP: specify switch
      ARM: dts: BCM5301X: WZR-1750DHP: specify switch
      ARM: dts: BCM5301X: WXR-1900DHP: specify switch
      ARM: dts: BCM5301X: Archer C5 v2: specify switch
      ARM: dts: BCM5301X: Archer C9 v1: specify switch
      ARM: dts: BCM5301X: DIR-885L: use gmac2
      ARM: dts: BCM5301X: use gmac2 as the CPU port
      ARM: dts: BCM5301X: enable GMACs in boards that use them
      ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
      ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
      ARM: dts: BCM5301X: enable gmac0 alongside gmac2

 .../devicetree/bindings/spi/brcm,bcm2835-spi.yaml  |  12 +++
 arch/arm/boot/dts/broadcom/bcm-cygnus.dtsi         |   2 +-
 arch/arm/boot/dts/broadcom/bcm-hr2.dtsi            |   2 +-
 arch/arm/boot/dts/broadcom/bcm-ns.dtsi             |  17 ++++
 arch/arm/boot/dts/broadcom/bcm-nsp.dtsi            |   9 +-
 arch/arm/boot/dts/broadcom/bcm2711-rpi-cm4-io.dts  |  21 ++++-
 arch/arm/boot/dts/broadcom/bcm2711.dtsi            |   9 ++
 arch/arm/boot/dts/broadcom/bcm2835-rpi-b.dts       |  14 ++-
 arch/arm/boot/dts/broadcom/bcm2835-rpi-cm1.dtsi    |   6 --
 arch/arm/boot/dts/broadcom/bcm2835-rpi-zero.dts    |  14 ++-
 arch/arm/boot/dts/broadcom/bcm2835-rpi.dtsi        |   2 +
 .../boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts    |  52 +++++++++++
 .../boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts    |  52 +++++++++++
 .../dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts   |   4 +
 .../bcm4708-buffalo-wzr-1166dhp-common.dtsi        |   3 -
 .../dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts   |  35 ++++++++
 .../dts/broadcom/bcm4708-linksys-ea6300-v1.dts     |  51 +++++++++++
 .../dts/broadcom/bcm4708-linksys-ea6500-v2.dts     |  52 +++++++++++
 .../boot/dts/broadcom/bcm4708-luxul-xap-1510.dts   |  10 +--
 .../boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts   |  10 +--
 .../boot/dts/broadcom/bcm4708-netgear-r6250.dts    |  27 ++++--
 .../boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts |  52 +++++++++++
 .../boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts  |  29 ++++--
 .../boot/dts/broadcom/bcm47081-asus-rt-n18u.dts    |  52 +++++++++++
 .../dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts  |   3 -
 .../dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts   |  35 ++++++++
 .../boot/dts/broadcom/bcm47081-luxul-xap-1410.dts  |  10 +--
 .../boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts  |  13 ++-
 .../dts/broadcom/bcm47081-tplink-archer-c5-v2.dts  |  35 ++++++++
 .../boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts   |   2 +
 .../boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts    |  37 ++++++++
 .../dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts   |  35 ++++++++
 .../boot/dts/broadcom/bcm4709-linksys-ea9200.dts   |  75 ++++++++++++++--
 .../boot/dts/broadcom/bcm4709-netgear-r7000.dts    |  52 +++++++++++
 .../boot/dts/broadcom/bcm4709-netgear-r8000.dts    |  23 +++--
 .../dts/broadcom/bcm4709-tplink-archer-c9-v1.dts   |  52 +++++++++++
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts  |   2 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi |   9 --
 .../boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts  |   2 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts   |   7 +-
 .../boot/dts/broadcom/bcm47094-dlink-dir-885l.dts  |  13 ++-
 .../boot/dts/broadcom/bcm47094-dlink-dir-890l.dts  |  14 +--
 .../dts/broadcom/bcm47094-linksys-panamera.dts     |  16 ++--
 .../boot/dts/broadcom/bcm47094-luxul-abr-4500.dts  |  14 ++-
 .../boot/dts/broadcom/bcm47094-luxul-xap-1610.dts  |  10 +--
 .../boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts  |  14 ++-
 .../boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts  |  10 +--
 .../boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts  |  13 ++-
 .../dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts    |  13 ++-
 .../boot/dts/broadcom/bcm47094-netgear-r8500.dts   |  52 +++++++++++
 arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts |  52 +++++++++++
 arch/arm/boot/dts/broadcom/bcm47189-tenda-ac9.dts  |  20 +++++
 .../arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts |  27 +-----
 .../dts/broadcom/bcm53016-dlink-dwl-8610ap.dts     |   2 +
 .../arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts |  25 +-----
 arch/arm/boot/dts/broadcom/bcm53573.dtsi           |   9 +-
 arch/arm/boot/dts/broadcom/bcm7445.dtsi            |   2 +-
 arch/arm/boot/dts/broadcom/bcm94708.dts            |   4 +
 arch/arm/boot/dts/broadcom/bcm94709.dts            |   4 +
 arch/arm/boot/dts/broadcom/bcm953012er.dts         |   1 -
 arch/arm/boot/dts/broadcom/bcm953012hr.dts         |   4 +
 arch/arm/boot/dts/broadcom/bcm953012k.dts          |   4 +
 .../boot/dts/broadcom/bcm958625-meraki-alamo.dtsi  | 100 ++++++++++++---------
 arch/arm/boot/dts/broadcom/bcm958625hr.dts         |   5 ++
 64 files changed, 1086 insertions(+), 271 deletions(-)
