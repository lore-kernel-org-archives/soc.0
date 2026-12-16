Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460210;
	b=4V+p3CcHK+ifjVSM09r+Ui7dK5FVBUQnfbkCVG39WaaVSdKX/mUcCOmtuJJdnkSzhvnx
	 BmnlTMPiXl0v3bDNbhAC8TXT7OCg0IdY6oE7Wo6/qqyiVc8YsZd7vGwk16kn6Pph+HAue
	 ImLJFq0m1kU2K3d2QzKVKXqCOWq/Fn8XiXenFm9TRv3IDquFVxWUauStUMOLRM94Ucnn7
	 8Xn7yFCTp5ic21eZi97swURuB4EBRwuicvqny75jXp5M2W6YRa+HknEJHLt0O8c+YB5El
	 MGdGgDHjoPcJHYgCtFZvMQrI5xl5/tSDy4iFyQHiqlmHHcxJoSQ7rmwKzlTz8nvs02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460210;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=ld+TQn3uhc5cAQ15Mv7W/1P1+3Ma678JEZJ5Mb48KKM=;
	b=2AA6WoRHb0BNTNzLQa7SWx7RuxFTr3Vba9YpPF1jmvPlC1t9Z3g3tgRPn0fKqEnRSvWR
	 yqTK+vYzFEp6tzQFs6YgTxroaVkpk7azyylGV2PYB5bYbE2zAN8d2gC5UEjo8E82AvBG1
	 ShFbAKS5+IvoKJG3dwmeUzjXXpH00WDgol7VEybeioT7jp6XvXtowqYI3rT/euU1eXIgn
	 uifd4tu5n1rtWqAqn6USBIoJbLiaLVqkzjo71/XE+q03/Gls+yZq3YDA+C7U1u3G1UVFW
	 cNos6yi2sg25SJnY0BTz3YGqLXjj/ldRplQBGw6JqavxTtljQs/B5hZ3rAAwWrmSoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKqdbCvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AB0606A324
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKqdbCvY
Received: by smtp.kernel.org (Postfix)
	id 950F71F01562; Wed, 16 Dec 2026 22:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EEEB1F00936
	for <soc@kernel.org>; Wed, 16 Dec 2026 22:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460209;
	bh=ld+TQn3uhc5cAQ15Mv7W/1P1+3Ma678JEZJ5Mb48KKM=;
	h=Subject:From:Date:To:Cc;
	b=XKqdbCvY9gf+pk6PvwXBzcKTV1U3HKK3xjdrmnca/eOyA8EM+rOgl65+QirAux0Fx
	 r6G6ncE+f4uCnP5dJKMyT5Ik4knvN7WzNtp4ftX+bAVyIsTiexxNNI1WkamOX/3z75
	 spxIshuNrELEGSPIDr/q7QW034I2tIzsH/O99thDQFUNSx3s8Nzk7iyR7JujoO/65S
	 13X2YQufntOz/a5Br70XZ30q3nMeBtdpRWEDZRueF9WY9DHu0+JZ+ytDWIrtSl9EKp
	 IbJPmxjBjSWsq9AE1wJYsmpslO6Yu2/QgJlf2Izb/oTi5QgL6CHZ7upUcM/bqImMoJ
	 1HmMSbHkuuI0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5BFFB3808236;
	Wed, 16 Dec 2026 22:30:09 +0000 (UTC)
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
 <179746020784.1970262.1380046407041369204.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 22:30:07 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Patch: [GIT,PULL] aspeed: Update MAINTAINERS for v7.5
  Submitter: Andrew Jeffery <andrew@codeconstruct.com.au>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240802/
  Lore link: https://lore.kernel.org/r/ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au

Patch: ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1
  Submitter: Linus Walleij <linusw@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240442/
  Lore link: https://lore.kernel.org/r/20261211-ux500-hash-fixes-v1-1-1a63b837b51d@kernel.org

Patch: [GIT,PULL] aspeed: First batch of arm64 devicetree changes for v7.5
  Submitter: Andrew Jeffery <andrew@codeconstruct.com.au>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240786/
  Lore link: https://lore.kernel.org/r/16cef29f19d4844fa4817c7c05405a7b19fd34a6.camel@codeconstruct.com.au

Patch: [GIT,PULL] RISC-V MIPS devicetree for v7.5
  Submitter: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240095/
  Lore link: https://lore.kernel.org/r/20261211150110.4035296-1-aleksa.paunovic@htecgroup.com

Patch: [GIT,PULL] aspeed: First batch of arm devicetree changes for v7.5
  Submitter: Andrew Jeffery <andrew@codeconstruct.com.au>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240772/
  Lore link: https://lore.kernel.org/r/e82fd43655a30b4136d5513bf93c1e475207fad8.camel@codeconstruct.com.au

Patch: [GIT,PULL] nuvoton: First batch of ARM devicetree changes for v7.5
  Submitter: Andrew Jeffery <andrew@codeconstruct.com.au>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240795/
  Lore link: https://lore.kernel.org/r/a19015d03d889bffd20be3c6d02d0a24cd2cbcb2.camel@codeconstruct.com.au


Total patches: 6

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


