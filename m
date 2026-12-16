Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438732;
	b=jlbAg95EXbFVEYRT1b5v8bfXQuSvHkq+KgtGbHu+DaL7sm3fc7Zh2Nmrv1/tR496ZjGo
	 Oc1Mi3Ezy7zn/q1bHdVQYrnJ3gCIpdzSPi7ADgdDoY0DNCKQd9vbymnM6YyJKdYj/gT8L
	 QkV1ZLA6WIBauOteVxMOw4Q7ffLDq9+SUKLnqK6O+4xD7CV3qqHAN5GqBZsAyEo4qC6bo
	 9zy3WEL8sv46EJesTQJT6LrM2du/V+ka0LufXI5M28XYGsI7jt9FEOeIU2by4IbB+29Bj
	 CebezYZWpqPsIoDCffXgeVLqOjzr5dwZctUxjINZmrnuVgcD7b+H6rP/yDKCqZC5LcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438732;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=ynTKZLNb5czR8ZYV2mI7mCtaDxO1Ewk9dTMoLioCUNM=;
	b=4VJE+nn332bfdRjUUtMDS3BWCMvVTjr+JEeJWDE3uKGdzVqiAIBRB/0UDcvvXKNdAjFG
	 GXfwE9YqwruEUjlDc4JuXU/T6sa/aPs24ZU4QwuoUEa7HNGA/SuM17psHBVBtPgRV2aS/
	 xQCd5wsuP18M++UBpuLeMoFpB9xfy5dd+Hxz4PAeh2CHbazuqCxTIkT1yRoSZw9VMuk9Z
	 BNWx4I4XcfCOsu5bKj7uRf1eb9YL09tkO5/z0QTWoKkH9SV1bNWFdHT48a6cbnAIUJesK
	 WRXxPAHq4pdVMeokIUAFlj4U0TFmlQ2sX1/cITCD/5cgoEx30FbY4PM56SK9H/qHTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgIcyQBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8A9606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgIcyQBa
Received: by smtp.kernel.org (Postfix)
	id 3E3391F01573; Wed, 16 Dec 2026 16:32:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26F461F01562;
	Wed, 16 Dec 2026 16:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438732;
	bh=ynTKZLNb5czR8ZYV2mI7mCtaDxO1Ewk9dTMoLioCUNM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DgIcyQBa1wpUpxToANQeI3czCdJDyhlWgJbcp1dRGEY4sbE+H87ks13yOUpXtn5Vo
	 o+cAE4XmSmZ9qoJx3bxfQY/PGekDl73LheFbAawBvyWxyo2ZaNbrk120YYjXkCs6E3
	 T/MT4FHV4/KhpSgd0kMoiL2A2PfzkfXoEqb3V6n8ysmHTd60UOfe8vi1G4RCo8yQEE
	 dhDPaIA1OST/xq+MnZrydMiE0NFdOyVl1bbCCQZbFOox/4qH5kSNHExMiN/9sy+Osf
	 IZf4KVoU6MNzf3eFtT/KZ92QiJyhLiW2Mya8/ZZN2v9gGxGiU1ZPT6nMXWdXDowsrv
	 iexSOkLZ8AJhA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8F13808236;
	Wed, 16 Dec 2026 16:32:12 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: mvebu: dt for v7.5 (#1)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743873064.1764740.12756076442422827982.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:10 +0000
References: <87cxr73m9c.fsf@BLaptop.bootlin.com>
In-Reply-To: <87cxr73m9c.fsf@BLaptop.bootlin.com>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 15:49:51 +0100 you wrote:
> Hi,
> 
> Here is the first pull request for dt for mvebu for v7.5.
> 
> Gregory
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: mvebu: dt for v7.5 (#1)
    https://git.kernel.org/soc/soc/c/3ad51b326f8b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


