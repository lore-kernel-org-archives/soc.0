Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646016;
	b=euIOT8oS7Mcq1BIY5sKDpEAMQkN/Dg5hLf0g2rWHkId3pDaEhbMAmVhCEDsRphiQE3y4
	 e67rNZ7q2ANesm3TQWgVX1x50R/Gi1e3R7M/I3lfSUb3NYkPfpeVeo0LB6YakKS8sR6pS
	 DPMdAH+00IKgWM60diduKUcGleJpuwdEvUyCsMWlgYz8Nu5VuxkTFPzw8Sd6Bewjtn6Ca
	 OEMxVcZIbIenJVFAYKwwtW+SU2mfRkIgvgtgujM8tNBO1ns8HXjGUHwqOH/zaby4inVeo
	 hS2MHpt2/7y1G3xCtCaKBQqn+ygvzdA6uH36j99dGUUxyQqk1T2SEfRGD1kuXyXco6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646016;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=x4LF82IrghA9soEB/kFLDAm4i+4mAhbrMMydLHBLTO0=;
	b=LLUK9gcXB433f123BJEtJXtvOa1bAtKCpId9teC3P/f9zxBknWqNuyAWqDh9lVwvHqfH
	 dyPZOlLrIclm6RpScdAHy1J6wVH4Z/CuhVBm3+sKePnNTTFDvOX560XBlJdt67rVK9H2P
	 cho9hZZuFibb7fH9UY8ihUA3pEM1TsvXNc5WSufgVvvo/2L3JQSKh3Bu0+JXYkSfuGuvz
	 rykzb91W9nb+ttzXQvlrUWYuLoMv+pSIyLgO76TTA4RiJn5+hlcQ+vbpAllXhWh722v3A
	 Gps2nOdtpZmXrdw13cTgjyOkf11NLaL1VPSypDo10xqbTYOswcRtn6lKUGvTiuJl9/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=d+mn2Yws;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B6F606A32D
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 02:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=d+mn2Yws
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797646126;
	bh=x4LF82IrghA9soEB/kFLDAm4i+4mAhbrMMydLHBLTO0=;
	h=Date:From:To:Cc:Subject:From;
	b=d+mn2Yws9nngJ3WX5KcCkKj5aQnrHD4l9iTdAxiDWb0Sj+RJrgcgla8wj8cp9aPxc
	 8/dp9rpYnbIwsAI30e5b52TZv6LVyk0scYWR1TaO8LK8LHnAqiiZLae8ijDwLs4zXt
	 XM94/1d6Jg8at8YjZ9/4Gu1Lz44QzgkYtHcDv1+inyloB1B8cfmg7pZJ75MVJKICmZ
	 ilfuheLlD0S3q/ull+c+M2O6/Q/qit3EpRsukp6R7m5Nz0fpalM/i+pQC6dsGOeDnv
	 xdDHDFHstsnRQ0lH8/cmZK0KvWl+bIl0yLGxraB1jy8JA18+v3j5qBmAGWG2E9xYel
	 B1US54xFb6Alg==
Date: Sat, 19 Dec 2026 10:06:43 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: soc@kernel.org, arm@kernel.org, soc@lists.linux.dev
Cc: Fugang Duan <fugang.duan@cixtech.com>,
	linux-arm-kernel@lists.infradead.org,
	cix-kernel-upstream@cixtech.com
Subject: [GIT PULL] CIX dts changes for v7.5-rc1
Message-ID: <20261219020643.GA1366139@gary-System-Product-Name>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/cixtech/linux-mainline.git tags/cix-dt-v7.5-rc1

for you to fetch changes up to 82301667a8a2937a15795542a16847546f0fe584:

  arm64: dts: cix: Add Sky1 DP PHY node (2026-12-19 09:38:25 +0800)

----------------------------------------------------------------
dt: add DP PHY node and fix PCIe RCSU addresses

----------------------------------------------------------------
Jianfeng Liu (1):
      arm64: dts: cix: sky1: fix RCSU strap/status reg of pcie_x2_rc node

Luo Liu (1):
      arm64: dts: cix: Add Sky1 DP PHY node

 arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
 arch/arm64/boot/dts/cix/sky1.dtsi         | 14 ++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)
