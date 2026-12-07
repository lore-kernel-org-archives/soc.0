Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677235;
	b=kVOnVAON2SdgMqU/zvOAe1dLOAJTomaJ3Ykr4dzzbsGlEQCDt0Z1Jc5RiXOlGK6pz6GT
	 xAgbTbacBGJZavfaktJ21PsRr7Qc6RqIULt0vvgE2xulbSWy0hyGrnfgNDa5Na5fHUSHL
	 zIWktvNJMAojazdCS/fs9KCsU6igQUwdEZ3DoJng9g9RM0nzrWgzQlz5a2ETeYUQkPRfX
	 QyKr4c2QsOXWNgFrk1H97/HFLeSGqVQb0qtt0ldnK/OpjiYHNPaSJVT8anWulIL0xan6a
	 ou7vTEckLiKg0HpEOuET+w38TV1da7MZvv1bnOaF/+P6CNc1MZg0Ecu+w7gEeTw3Uuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677235;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=rB+43zpI77ZUDNWZPETnED95MBZcHT8y9GFdVDNxHuE=;
	b=YWT5H5tp8hQoSqXNdLyFG4/f1Ac/RiAcOnYPBoXVelmWpYiReYDHPKFJjhPgT3oqXEEH
	 MNXKoPZm0gpdmVy40xsqPptVToo/GbeMrn7+gQkVaPhkXIlQKWG1NLCA4Funp2fV10kj1
	 JSdffP9X52V1CMVrv6fHpvdXtPwT+5QaEapKcvxeAIeld5HCUtHFLCTXWaHkeT0kNtkS8
	 6NLmSMxUqdJS+/A1K9VZWc9+Y8Wnvtf33nUanMXnd36WGhbDa+r6VvPPX8XEJhaIeO4gZ
	 kyWqNBk0Nu1YZvT3s37aXdSOZArbJEqvPiCHXmL/ovj8P/1/mXrlqUjDSI7GS4cvCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+Gxn4Hc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA7B606A31C
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+Gxn4Hc
Received: by smtp.kernel.org (Postfix)
	id 3DBC31F00A04; Mon,  7 Dec 2026 21:00:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A7F1F00936;
	Mon,  7 Dec 2026 21:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677235;
	bh=rB+43zpI77ZUDNWZPETnED95MBZcHT8y9GFdVDNxHuE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g+Gxn4HcNZHqnYa/9JmLPxtapwtrhKz47BYS+OyBGoBoP4aGCPiRB/5DJrKUKESmg
	 4Hhmv3TMlVhyxmW8ysZI4GVYezbL0hedq4bcEr8yUbbjTQBGdMRwSn+yQOUui+PgpW
	 UIkey1SxWXQIoETOmUmqWXrlJUYCuhV4dIOQAcWHuK2GfsI0n5whQWwcbDdv3l0buA
	 mRQXFGde4Laub74+3u5dISNpgBQ6ffvsAIQLBIXr2TMdoNuFrg6RAIkI21/v2mdktw
	 /6dHUmR4uC8kDOZrm99ndNaBNYMHm2Gb6seqIcGJ3AjsBrGbwBz6+3r1AdK+DpsmYK
	 EgTAhn81ugLPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C898380044D;
	Mon,  7 Dec 2026 21:00:35 +0000 (UTC)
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
Subject: Re: [GIT PULL] TEE fix4 for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723365.252489.1880965152214988788.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:33 +0000
References: <20261203083447.GA135282@rayden>
In-Reply-To: <20261203083447.GA135282@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 09:34:47 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small protected DMA memory fix for the TEE subsystem.
> This has only been in linux-next for a couple of days.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] TEE fix4 for v7.4
    https://git.kernel.org/soc/soc/c/7f38fc5fc44e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


