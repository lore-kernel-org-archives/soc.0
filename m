Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529837;
	b=qQYDzWsqISk0Ou43zEsIKA7+U/rCNpcrum9t1XuQ4KnFflcwIombL05Te1U7E08AUtJd
	 Vbc6rIWAbXTf6QZneZoNNW4H0tI55KPRPoQaAAvD1DLlf48IPRRFaluo8qxcnUkhMeqe7
	 FJzbLvYKQLDgs669CGppKiUnND4zhdK05s0VQnv5GuJRpoqFn5gwN/v7CpJUmAT7zee5v
	 MVE0Abf1Vr7yyW+lPbkEm9Ia5OtO4ban2WRd2mMtoIJSmDVr/J3A5GZV4dnq6oH2Mjo9a
	 Drie0COTLRRtTNzq9ACt+xL3DxGdDZ9AwlLlKlHPol6ih09Ff+7F8LRSWRi80m5Sj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529837;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=XE6t6kca3JvUQzJ7ZbYYEL/9r/3A8InJO868cmvwZLI=;
	b=GJBF6KJzGNbwMTE429Z64czM/fNmy2aYzQSxMdV4qpMxBZDtPoqjjegNus2ur42FIxFG
	 0EywVvvG+ULpoEwgat6r9v90QXAq12M6dq8ZErnREnwyl2/Y09+t+3NcJrqZPkJ1odHua
	 PZzeePDSYEnUiz+Y6LprtiaYup7wmWwfZY5RV+fmoiEkcr6v/3nj+N+6HnX0fILMThCGN
	 4GjVYn8rLGEmWkv7WkyzOYPiPfcv26KFFvXeK1yrhGRTgus7xCpCOk+Ew72JgFnXTtKdw
	 B2uKdTpvenoHDsjEOOo7X27itRtiqlIJlJiDrYmWQPKfDkXLwseiVJwfG2N3KdfroCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcAvKfHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B735606A31D
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 17:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcAvKfHf
Received: by smtp.kernel.org (Postfix)
	id 270D51F000DB; Thu, 17 Dec 2026 17:50:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1134B1F000DA
	for <soc@kernel.org>; Thu, 17 Dec 2026 17:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529837;
	bh=XE6t6kca3JvUQzJ7ZbYYEL/9r/3A8InJO868cmvwZLI=;
	h=Subject:From:Date:To:Cc;
	b=YcAvKfHfDJ+M95tSUSvgOXOyKjWBzCZnpxcTcgZ75Dz//RMNpGh2XTzGPDXJwTxc9
	 0m1psyw7fvyj1/sLGvKXR/yR4ZtEYwsHip/10BYTSSKNNzrj+j/noZF0jC89hBjyPQ
	 2PTtJ9JYH8QnpD+Hmy+4LBCXu+nOFDzx+5qAEqOFY9XqKQ1/G5S0323VpRTZsgviNQ
	 jzGVuo4ikN3oEu2Aj78o9ozrkyf6Hni6HGeCZIwchEmmQBDyL+5NBC8Z7ehOBvNZzs
	 5GmzxOu4r1t5RmeQz9dWIDCHvxHcoPE6uVhr85lyY3jJHOi418U+SQTvz1wGl08+9T
	 i2MlJJNFEwrFg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EC1FA380823D;
	Thu, 17 Dec 2026 17:50:36 +0000 (UTC)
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
 <179752983546.594610.6264680714191972491.git-patchwork-summary@kernel.org>
Date: Thu, 17 Dec 2026 17:50:35 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Series: [GIT,PULL,1/5] Broadcom defconfig changes for 7.5
  Submitter: Florian Fainelli <florian.fainelli@broadcom.com>
  Patchwork: https://patchwork.kernel.org/series/1239160/
  Lore link: https://lore.kernel.org/r/20261210235020.1277655-1-florian.fainelli@broadcom.com
    Patches: [GIT,PULL,1/5] Broadcom defconfig changes for 7.5
             [GIT,PULL,2/5] Broadcom devicetree changes for 7.5
             [GIT,PULL,3/5] Broadcom devicetree-arm64 changes for 7.5
             [GIT,PULL,4/5] Broadcom drivers changes for 7.5
             [GIT,PULL,5/5] Broadcom soc changes for 7.5

Patch: [GIT,PULL] More Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1246028/
  Lore link: https://lore.kernel.org/r/20261216222623.1732154-1-andersson@kernel.org

Patch: [GIT,PULL] nuvoton: First batch of arm64 devicetree changes for v7.5
  Submitter: Andrew Jeffery <andrew@codeconstruct.com.au>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240777/
  Lore link: https://lore.kernel.org/r/740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au

Patch: [GIT,PULL] Even more Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1246029/
  Lore link: https://lore.kernel.org/r/20261216222939.1732484-1-andersson@kernel.org


Total patches: 8

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


