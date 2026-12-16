Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457213;
	b=4/Ghespr0ki6jaV7S6alXKwn5DcSZyY2LmSyzgarO9OXBYrnkKMZN3NWfsWn9x1KnnUW
	 /n1o4HmV9aXpMToG/MEaeCzW7bAUzTSiaDuoHqA3TJaLDqVamGlyGBD4OVc0xsO+xX4VM
	 JCG2S3VYiMRifxMBvmtWT1uUGeND5mlWbHwUUmUiiYUF78Nu9bWbpt6czT9c9y0RffjaD
	 qNfpEDQiWqxR9NRQ1c8qDtwcSR9QIvDTukDOfVmz88RDWSFZczrB+aBHYU1V0bTXsoy7L
	 QQAOJ/6Hj/he1Rl/4xt50Xzci8FNIR4Ig8WNqjn9hlwK16obkOR9Jz6FlY8p0yX/ubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457213;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=HUc1spP/L0NytTk0/hY0UZ2sFKJD5gQdOd3QsV8D8ow=;
	b=EWnMWhppv+2MP2STWd6eP5RMtu4767gkdzYaB/uWNiXH6ZMIvSX1JxEP7Ti+MrNPAavL
	 fAGJpdDEd8y1nl5cHHKXn3nAnYfVNOF7iTix0TUwEp4+bbSpPiuq4ntvOQGMsyPKXLWp5
	 xKZHCsMaHxU3o9RUOCmXSB0UQt8TWrWgZvITJrqmkncY3bW0SiO6Usypu9nBt54jNhGA2
	 cHm177qlBtp9Aa96g5jDhtGBnzDqNW1UZWVvdvdfKpdJDTjfhq1WQEoXU+nnvcl+3V8xm
	 kHimrIfncONmsS+SZRYkAPg4KK00mFkiK3PXkj2spAhK/RJGSBExUDkqiX+LoPGpXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alRetJ4F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FFD606A684
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 21:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alRetJ4F
Received: by smtp.kernel.org (Postfix)
	id D1C181F01562; Wed, 16 Dec 2026 21:40:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB76F1F00936
	for <soc@kernel.org>; Wed, 16 Dec 2026 21:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457212;
	bh=HUc1spP/L0NytTk0/hY0UZ2sFKJD5gQdOd3QsV8D8ow=;
	h=Subject:From:Date:To:Cc;
	b=alRetJ4Fj5gCUVCTQrOmbFf1sTl3IBaRmR/JQvqHC6SSCBFc3NOzbIOhXvnVtsbp5
	 gMyfPTAJOBziwRn0FIrkw64RPQL+NgxEzy0IAjmwpk4H4WjRZojAYTOOZfTF9pSYf7
	 a+3vdVbP3Ib8AuSap4ae3DUngrr9JOslGF9qxD3kNo+HHXLkWu9jILQ+wjG5Nf2MoU
	 /nC4lc5HBAH1M4fpwVWtoZ1ov378h855RAKiUEH5P6tfj29fd8QXzG9Dp4kRj9wcvw
	 T9eYAL2PtAYPCVN+abTxo+A6ydQkugRjoPffbDkJFmxKICZ2UkdfhL4Hb3wvrJGDSh
	 8wNQPJerJ2YrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 991E83808236;
	Wed, 16 Dec 2026 21:40:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Patchwork summary for: linux-soc
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179745721106.1947054.7932430400858683784.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 21:40:11 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Patch: [GIT,PULL] More Qualcomm Arm64 defconfig updates for v7.5
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1243500/
  Lore link: https://lore.kernel.org/r/20261214222435.1457879-1-andersson@kernel.org

Series: [GIT,PULL,1/2] Allwinner driver changes for 7.5
  Submitter: Chen-Yu Tsai <wens@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1238908/
  Lore link: https://lore.kernel.org/r/axroy3xDDCfHJRFT@home.wens.tw
    Patches: [GIT,PULL,1/2] Allwinner driver changes for 7.5

Patch: [GIT,PULL] More Qualcomm driver updates for v7.5
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1243507/
  Lore link: https://lore.kernel.org/r/20261214222550.1458062-1-andersson@kernel.org


Total patches: 3

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


