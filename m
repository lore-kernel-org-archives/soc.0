Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677229;
	b=Dm1y4BcLw8hHbZBZl8zVb/KWKWK1HQvceMrgzfLEb8RzxRvHnqcmEEsg+vL5BaHQg4QI
	 3EUWPpcS9l9/ummeYNkPhymCac7+Zshyz1AnCywwNFGJpYy41hqFNonDSxM9u4TK5Rp/s
	 PiHif+GEac7LNHLfBN/54Px11wVD40hAIxraulm74Lx/wNMHqSb8Ch0npaUtL1LNccQsP
	 TR8zzFHSrQ5Kp9ppjtho4Xj299IniZt1j8xKWUF0KTz5dAcNeRcMUTiG3p3U2q6taHyPW
	 +z13AJaMWmi/P87cszanEa2kQ2WEoIZDn5Z2zdwz//YOy84xI1zQVuWksVz6UfNrsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677229;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=OCvUWrAlzuT7WTdI/x7wHxWChU87W3KPiOnnnEmiFpE=;
	b=edcP1LKX26sl8GsEZtBIZIs+N0aBhgj5RW/9cPkgEy/GfRSM+zNlvl3Z2l8KPT5tGMX1
	 7I5UbdXXvbZE9zRnEWgyLVTwH7K6fd85eurMaAyLRPD1XRIbTc37nfg9Yaqt1Kipo9SEi
	 EcD9oA/v41fNLVC6XvBF21ef4qjhEGRDhRXB1vCXKjyEzF7qdFWZnVYamc4WhYZKJnSMo
	 4v6U8COX8ifE6K5AiG74cZInct4OdXn9RkTvLPVqFtoO/wDk9WMDW9PjY25aK5uvFxW2J
	 ou5QTThwhJbZYQqsAcQ6aYxSFdHnpZWjYfTKAegZi5lcQ1Y5CgJK2RRTl/X7CqtnEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL00NSYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2DD606A32F
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL00NSYR
Received: by smtp.kernel.org (Postfix)
	id 3E1931F00A06; Mon,  7 Dec 2026 21:00:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D361F00A04
	for <soc@kernel.org>; Mon,  7 Dec 2026 21:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677229;
	bh=OCvUWrAlzuT7WTdI/x7wHxWChU87W3KPiOnnnEmiFpE=;
	h=Subject:From:Date:To:Cc;
	b=HL00NSYRzaamHZMzQn5bBcdVtlylrVpmNpUHxSukpvu5boMwKsB8266e+BnP5RUIY
	 zd9GyPVMf1gkIDDfYH0+xRTF9WXMc4/4W0bKgfHoKVOAbavEuFzSzKHmyK8rfPLAjf
	 qigi/3gxB52PgnHzcMLEqPdHhhgSjpCQlIBH4jDybXtj/AQ3TsIKjcqDCEMkBumxIK
	 IzfEbHmgXvDMVzrd/BWvuvM9L1P4cAMCTjGgw9qJTLCDHxNbPAdrWng5W4Mrg3dqci
	 jjH06Eh9yuJ7nToy4ybIDBTvtHjc0BVhuDRqJlx1Vb+D+7kXzS2VkrpGtP6tCtfCJG
	 zW4BAIDjFlbpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9AC380044D;
	Mon,  7 Dec 2026 21:00:29 +0000 (UTC)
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
 <179667722760.252489.1664238184873115833.git-patchwork-summary@kernel.org>
Date: Mon, 07 Dec 2026 21:00:27 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Patch: [GIT,PULL] QTEE fix for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1224317/
  Lore link: https://lore.kernel.org/r/20261127104759.GA2747365@rayden

Patch: [GIT,PULL] Qualcomm Arm64 DeviceTree fixes for v7.4
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1223663/
  Lore link: https://lore.kernel.org/r/20261126193202.6214-1-andersson@kernel.org

Patch: [GIT,PULL] Qualcomm driver fixes for v7.4
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1223657/
  Lore link: https://lore.kernel.org/r/20261126192334.5073-1-andersson@kernel.org

Patch: [GIT,PULL] TEE fix4 for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230319/
  Lore link: https://lore.kernel.org/r/20261203083447.GA135282@rayden

Patch: [GIT,PULL] OP-TEE fix for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230346/
  Lore link: https://lore.kernel.org/r/20261203084741.GA136796@rayden

Patch: [GIT,PULL] TEE fix2 for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230282/
  Lore link: https://lore.kernel.org/r/20261203075108.GA132277@rayden

Patch: [GIT,PULL] TEE fix3 for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230286/
  Lore link: https://lore.kernel.org/r/20261203075722.GA132907@rayden

Series: [GIT,PULL,1/2] soc/tegra: Fixes for v7.4
  Submitter: Thierry Reding <thierry.reding@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234365/
  Lore link: https://lore.kernel.org/r/20261207130458.1402943-1-thierry.reding@kernel.org
    Patches: [GIT,PULL,1/2] soc/tegra: Fixes for v7.4
             [GIT,PULL,2/2] arm64: tegra: Fixes for v7.4


Total patches: 9

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


