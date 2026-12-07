Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677236;
	b=v1obd3H6fxGbIQMGwABB80W/GDU7y7qtXLQuP8G68J7HoJ7zVpGAOFDgVdcnaY/y3lbk
	 85e5PhQTcXHVfPasiKDGYn9TVv067j6lDf8219TXc003kVwUEFy+gl5FnFOlZMF1kqbS6
	 HKz2eVmrgVr+a0Z3QWhcyaTjNvY9VFWd2mYIqmWGU+PapV2+6TubPGO2Yz5crTNNTMU0B
	 SMduzo01HpG4qkQJrNeAl1Wm4ERqbaX0+5uMLJGOgLKa81Ka9p20YgWErLvmeH8Ms8mUL
	 ckc18/HmzZJhahne8bK3W8IaGBQHQ+XWZKH13BwuKv0epwJPMvPJUs72sNYAgyF2dUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677236;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=h/6mpURtbVdNn0KFx1C8N3ljxM6+3vsqpctDaphx3bw=;
	b=AbW97ug1OmAs4zlNv1vehBjEeIHitWw/0ykC5lpmTD806425YAkUPuZAIG2yDDh0SWYY
	 lpZwyflfTiovJFHNmkl+QD1ww8EFY5BkDia8o32hza8wOh2LSrbRFE5axO7E5+tkYZFlb
	 b0AQhysCBS7Ykl71LYIjeZ5WwnnsuACjYUDjbd4HKykqaZt3D7VqCAw4K95vjjfC0AFBw
	 egT1nkdRmlQqabZPvbyECIKP0sB0H6e5IvumCLTrOmKPuskw/91MjUcTlKtmKm4ckGVRJ
	 NpwdlMsY7wJZbXl3Hrp3AE9TSDtPddGM7VWg1hsi/3m4dkC+XQzq2LTS2IQVWthHd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jH0xnaNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C94606A333
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jH0xnaNI
Received: by smtp.kernel.org (Postfix)
	id B729A1F00A04; Mon,  7 Dec 2026 21:00:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18071F00936;
	Mon,  7 Dec 2026 21:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677236;
	bh=h/6mpURtbVdNn0KFx1C8N3ljxM6+3vsqpctDaphx3bw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jH0xnaNIQ+6W4ID810/kyYVTAWkrKgxOcB2iCOYAOu8n1g8scMlz1Ckpzr2V9/J0h
	 LqgqqTL2F8WQi4PPkHh43WAQMSLvdPbXrmLB2jTDItZYvJNC9sxQ+PcKExnICzMk7C
	 ybYz22/5l8oen640RdSXpzNqCmeu12GgAW7Rdh5pM5BC9zrZ4p5N5IDyHSvU4Ts8QX
	 Pk+/U+94STOspqKYSkH/eI+wKrfZrffb7as7s/GFaShzooe/VOQErMEVyoHyBWY5Zz
	 rTflbMXvx7UOEymiuNwf5GO88EVK3QnTcAYQ/tCmTx0Bx8J3N5Qmo+jcFItu1/Ti64
	 05CxVUux6iOBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A27380044D;
	Mon,  7 Dec 2026 21:00:36 +0000 (UTC)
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
Subject: Re: [GIT PULL] OP-TEE fix for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723514.252489.4476038473119490717.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:35 +0000
References: <20261203084741.GA136796@rayden>
In-Reply-To: <20261203084741.GA136796@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 09:47:41 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small fix for the OP-TEE driver.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] OP-TEE fix for v7.4
    https://git.kernel.org/soc/soc/c/b723dbb723f9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


