Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430804;
	b=JbVX1Q2X8kw2MrtcCmdi/XcGhjt9q8JwK+1Hr8l/QGAr1uv2S6Qtm2hGZF86t/zfvpSV
	 P/fJWZQisJBECRkZByZRhtooo67BudYUg7D9JxNkkkwMjbPJImXLDo6kGiCqpHJ+Q9KhS
	 D/NCtLKLwSovSfKXXyfmhR/wNhG4F0SZJjSV1eSBEd3JWomWp7mEJqOsc8uqjAtLcobBE
	 yyYgHiauEUaO9SaBXlWq+98wjuPKsmV/U37jzm2vanUQ5AW/hA8gaXdfiHSXrjL4osRcN
	 u+tjHNe499vXeeD5pAwNO3PjwhXJDbK1qGF8g7D6RUPxGWm2sVsIz2Pv5D6wgDKdIxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430804;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=0miPpMQKnu9kJDNdTqdcn+5bcfXtVLQkD/1+IpyeGJ8=;
	b=wmOH/YTmmx3JoiPPrWcUfJKHpsJcPHxL1pBeG1fRhBadwOOhLvMClqLpU+FSktX91x6i
	 xgIQKr04lArhbmUdyeoylZvgWDbZhJyAyW3CFpOgTyz2vSqcr5Wpd5ZSXEb2ClZq1cQMk
	 xBJpm1dEjJT/tWc4JorGx0LxS801pN9H3zEf+Ufu8o0vJt3bu96E4DSgr5Z1rX7gjKyNx
	 asbyj7cqeXzurKEHgJXxFs81N/f2hc5sKzjLAWs0c+2GMOQeHTr+IGHvObmCHgCkdSttH
	 f2ZmRtJZ0BtCht6AtrfnMohhHJEhY+Hzgy7n2D4gWi9EF5GHjLWNqZxJ7jRfHZABMKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgEjPC6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD03606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 14:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgEjPC6c
Received: by smtp.kernel.org (Postfix)
	id 888351F01562; Wed, 16 Dec 2026 14:20:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A371F00936
	for <soc@kernel.org>; Wed, 16 Dec 2026 14:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430804;
	bh=0miPpMQKnu9kJDNdTqdcn+5bcfXtVLQkD/1+IpyeGJ8=;
	h=Subject:From:Date:To:Cc;
	b=XgEjPC6c2OnnKfiYfEoI42jtK7sJIs0qAJtF+uPKjJyrBXg8QUYBT4mYZlRQlpqo6
	 NpSYb9J4XPHELhzleyre+thEEZBAq12Vy/2TM1Cbt9sAtXusOHC0VghqAZTxitDd8m
	 LyC9pdS1613w60G6mQaN/otnBdMC4TRv+7MZ7a4v4LDeYeOMYe39H1/5UCym+DeESz
	 U5+aN0g+d8XtjENl4Bay0m23SHHfFy+UxpKV96gTwbu4LuAMa9QlyB5ifEhhTU+INB
	 jDFBy5lMJm6nwWzzaGvOJt0DpLe+NDvZ0Zr6Y2SyQ3JDT582grOSDvQAOX3w9k2FmJ
	 OYJcbxg1dfKIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 4DF49392EE0D;
	Wed, 16 Dec 2026 14:20:04 +0000 (UTC)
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
 <179743080276.1194160.9515030296040536444.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 14:20:02 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (arm/fixes):

Patch: [GIT,PULL] One more Arm64 DeviceTree fix for 7.4
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239320/
  Lore link: https://lore.kernel.org/r/20261211033918.825137-1-andersson@kernel.org

Patch: [GIT,PULL] ARM: mvebu: fixes for v7.4 (#1)
  Submitter: Gregory CLEMENT <gregory.clement@bootlin.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240066/
  Lore link: https://lore.kernel.org/r/87fqw33mfl.fsf@BLaptop.bootlin.com


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


