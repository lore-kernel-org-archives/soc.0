Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946641;
	b=YbqBqa3HKioHDgdTNWK20BgWGI+GosO+rOIBkSXdSNvjx+S6JHETjIt6yxzzYVAIC1HZ
	 7eZqoOz7awi2DvZOrT+wR/eHqrlam9r4ybcAJnvvyv0AfZpPD80okFy3dxDfbEu7IPPQz
	 Uaj9RwcIFFTgPcmP3vj16yi3e757FDu8GL2orSFHbVwGyarn90lXnGwJhZ4uxcN0q3u1m
	 UPz1AMjKN0RxYlL5wZb26scKKX9pLsnA14xmgjuWzaZIa5GZWfYvPvxc9w881i8RWMBby
	 KOLbKOMkkcNqbHW7hR70VRcubCf+EgPP2k9g07pXr2cArHO2erxCyrsX1on0wD/19Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946641;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:DKIM-Signature:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=;
	b=AIhVWZCbabNDZmLT+oYpUJejxv6FnoRL9f+5PiSPFP2+D8UI8zaGjzH7Qb6bTDug6QPi
	 U0U7qclewsNbGCdVxzYE1oU9L+mrpEstzoEOrz9OPLizYKXMahbJGC1QzaJRltioj3t+Y
	 8sLC9jGveewYJJfBBQQjIxa9+14fpk5xs+JvS3t2Cgni9E7bDfBXIKZ+SDmsv+JF10Ycb
	 OnZNqoYvxSTRUhSZfeVX/eV7lnj6j1hUZ4tRVWKBzIjPFRvRgwgt73V4rLJVb33+2SRFr
	 amc7AZgQ5Yg9+pIiMAZh1YLv8oveWU8PBnppogt1eoY0Yy7ZlzCpb41TDcDAxBGFKBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TMzhfTD9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D8606A31A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TMzhfTD9
Received: by smtp.kernel.org (Postfix)
	id 6A43D1F00A10; Thu, 10 Dec 2026 23:50:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946641;
	b=rXHrN6X4k5Lr3WwdAWm4D9znAkz670KENcnyTX92LHflQGmGclZXAlvREv9qGRxe4bDU
	 RXAp58CF+DhJ/lqXsm2dEmUx01CmO9WKQyLpyc3xNsfLY3FjaU8PmaFr4HXReb4fnpe+E
	 BLL/KTljCXuhha24PHKTdWZbrO4du7GYgPM4bJV2+yN3SZf0A6GF1hc5LfO67QSXudLrM
	 /KhbXmnSIulnA1EbDDSOZ/JE2/ODRye5ZGhXyOWQydlC64wflGoHZNRSjHtQhp9RKsOna
	 1aOkFOH3n/9DPFGmzqzt5pFtK59KBeODte7fI5qpZ6158R5kHzgztDw4YwgJGXae30A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946641;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=;
	b=c7yqqyyqXD+3STIShO2llqnMcbR34EIpfhpoLGQcKs5rw+RESUhvHgmTiHPVTifvaao+
	 knaemuGabqQYMhPBHPc23RyrNSllA7hZD9p7cp4yfjtk4I0yXubiHNCHkVKtDt/2aKRpX
	 mGRfQPmw+kTio/wmsdYat+FGSAgeRT/ZFQAzP7LY3EjQxmAROPIjjH4QfxTJiN9Z0mXcE
	 HLudjNgOSxCIpgW5MTAx5d44YcPFrgCeplVIoSlwnBW0VLiJYAbweUSIhdlxy8tQPiSNd
	 rKJiMa6kJ6goo/H+HaNOK3eIzAABHw3HT6I44Farm2kSdY9PyJKGfZwBNfUQ/kwm5ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TMzhfTD9;
	dmarc=fail header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D05EB1F00A06
	for <soc@kernel.org>; Thu, 10 Dec 2026 23:50:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TMzhfTD9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org D05EB1F00A06
Authentication-Results: smtp.kernel.org; dmarc=fail (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so242515a12.0
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946640; x=1797551440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=;
        b=ua/ypxXTO/9+bjEg4dhiChiJ2PbbuO9+bjmc6ipATmSWDOVYGLsjCzuSOb4wIVd7HL
         uD51f0F/QQQQpRShF3hgdMkPA5Ah4KtvJFo+O18td2joMvLxXIb5R1eRE7Oz9a5I9N4s
         LsY+etXZ0PZwsRKvZCHdsn4IBGAZscmydL2FXbTRWNplXOpSElnUqFlbOCA3t3Epb1Rt
         6b14zQqg529w/KDkKOwYkNX5XapKPY5S8g12H1XE1xL6xNPoRT7kO+oubLdMBqOHyt6F
         /PTny9jjeIRpz0yINfMkoa5w2UaQn9AQJw4d4U5HTMvOp+wqRAh8SkAuEZ+AeTx2mqaS
         F3GQ==
X-Gm-Message-State: AB4q+uE9sde1HvdawgcToJVL0/NexDA0q7S9sLprELeBTI9fLswQ2ZUQ
	pXNJyXhEuDahGGO4ZggVpDFyiUnL6R7VJ44GQPa83pGJlelwjTMs5RAl4wFVIOEH8/1gBYXPrKn
	i+iH3YN8rq9mXefcvr05c5ZVcWAyFvO3nNP5rp1IzQy98YZjo6erIyHWRqNBAx0iiEQE9wH8moc
	n7rOtuQ5tCYMeAwnyGyyveEUKYmNDPHS3yiibGWX2PqLlHtJr4+IKty57afJ70CVMcmn/Fxsi/d
	hpZrg==
X-Gm-Gg: AZFdTZciWcYgPUcx0qdNKAMWBlDdm9GgkQY3dKG3zP3R1vz6NOmeXfvriADF/mSbhfM
	ISKdiJ0QgPWQ7hZbnd+GXbOjiEKiewWhh72LQpPbsRTYGEIazuyFxPXyBvZ/nERSDIzTxAran7T
	iFEebZ1RXJEtp7bGHg+2puuZnVUI1eT0E/6oZEnAIONax3DqPqSt0wo2sIh9fwbgx7U0xgk2Kkl
	Fhh1HZ6HfU9WIlPmJ2A8sW9t7viEf237SFJnALVyqSPsFS3axrqWwTWpDOn/gHtxD6sjfwq+mMg
	naxDy3NhOLlCkS8nDIO4T5252R4rryE8uDaAQOdsiZ8GWAnbIvZmvgTyg14sm/uDLkrZW+dr/gn
	aOhyXboffYPqB0SMCQtbb68AC38rqqLg+MjnryndXNThfBtZTr2L67hqwjamoqse0
X-Received: by 2002:a17:90a:c2c6:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b8ba83888bmr566869a91.48.1796946640164;
        Thu, 10 Dec 2026 15:50:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf33550bsm119387a91.4.2026.12.10.15.50.38
        for <soc@kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e8d663d7aso10015271cf.0
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946638; x=1797551438; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=;
        b=TMzhfTD9r3JLboaxpQiefHIisrLl4EdtWefKWD/dBWNbP1SOacqf05lInJoTZVfE7Y
         I/hTHqDrydoFWPz6vR8eoVH9yOkSqUh5Ii2knz4DdQCrflQxqhKJnoMO/qErq8xvHGld
         Lveut6SOXHbTBAe8V/XOmTs3LIaBM9+jTjmFE=
X-Received: by 2002:a05:622a:1211:b0:533:9754:ec7 with SMTP id d75a77b69052e-55e990daf1bmr21432181cf.46.1796946637698;
        Thu, 10 Dec 2026 15:50:37 -0800 (PST)
X-Received: by 2002:a05:622a:1211:b0:533:9754:ec7 with SMTP id d75a77b69052e-55e990daf1bmr21431781cf.46.1796946637030;
        Thu, 10 Dec 2026 15:50:37 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:35 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 3/5] Broadcom devicetree-arm64 changes for 7.5
Date: Thu, 10 Dec 2026 15:50:18 -0800
Message-ID: <20261210235020.1277655-3-florian.fainelli@broadcom.com>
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
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/devicetree-arm64

for you to fetch changes up to 5922e72ae0d52c4776094ec1068993d1f1647697:

  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1 (2026-12-04 19:55:28 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM64-based SoCs Device Tree changes
for 7.5, please pull the following:

- Kordian adds the TP-Link Archer AX6000 v1 (BCM4908) board Device Tree
  along with its binding documentation

- Gregor adds the reboot modes to the BCM2712 firmware node

----------------------------------------------------------------
Gregor Herburger (1):
      arm64: dts: broadcom: bcm2712: Add reboot modes to firmware node

Kordian Chmielewski (2):
      dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
      arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1

 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml   |   1 +
 .../boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi    |   2 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile       |   1 +
 .../bcmbca/bcm4908-tplink-archer-ax6000-v1.dts     | 113 +++++++++++++++++++++
 4 files changed, 117 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
