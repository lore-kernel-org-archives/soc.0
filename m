Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677238;
	b=pt4EwLF8x55qjl+JwuJp7c97ctRpF9H7nK+Bd7mrtyvxGB1BqJ7anLN/d6OIJlicWu+q
	 0UoVVA4RRXQDnRFb+WWOOeuUh9QPG4kf3F02yhdmO/fC5cXdS0+zcEfXycOmPRBIlHvDW
	 9Ntepda1le6dkbpUAlGGMzIyi2ILGJ/bID1X3eZQ3Sf65ymV7bWjNSwyi/LlBNRVcT6wV
	 1G17CjacW1FOD0i3WSWAT+pGQKNZ2s6YIfy2rqhN118hyZh8ymhKPoi4BcrRvELOXxh15
	 kzqsyXewyCc9pvSpgZysla/gB7HS6eWLSNfSbFVgwPvTqsXJ2miScO8pgMF65Hvh5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677238;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=Hy2wbmwYCnSfArAp2MXAfxXBi7topvtWcnooU2Yu4Zw=;
	b=RBBPQz4IG5erlAjqgq1/V/GnaF2zlyOvqEeQBfHAdbJkpwV0oEi1e7PmXf0MW4KFIGCF
	 d9fwqv17oH7ocCz9Wl8PLdduKzy4mvabtRpu6L6iwwTWbAFD2GLjdwDJ0XPzCFL2Qbzoy
	 nTX8laSV5LpLI1dvw9z2Qv+Irq8EcpZ3wXzwYmqZMmo+x5WkuqfN6tXC0pdKbv/O4uSkR
	 tc7EHaKxi0ANwr+irYkZazh8TWHxJIuoWmqZO0XXZMgLbEEx2dHiGcVLXSRfkVEJkYwy9
	 9k4+QUmzHsmrnfrC6yhBjUjJB+ZUxDP8vQ8irA+EusbfJI1Rmpd5B2lAB1YSYavBuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X040QsdK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C80606A333
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X040QsdK
Received: by smtp.kernel.org (Postfix)
	id 3C2D91F00A12; Mon,  7 Dec 2026 21:00:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268F61F00A06;
	Mon,  7 Dec 2026 21:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677238;
	bh=Hy2wbmwYCnSfArAp2MXAfxXBi7topvtWcnooU2Yu4Zw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X040QsdKm3La6GvBL7wRQr4huCgHrWEVIWPe91CawdpdwnZQEYH/lgcwGDrQZv5er
	 NnMB05DnlHVICCREVxhiH33S8j6qMdlqiJpcg6RNIPg6TsUeAD/yKg2v0PTncZ0RHi
	 xRK3kN9ewJ1BeCGZBLdIvJQLJsd8cTPVl3Y9V0pjjSNFSqUzbznkYt52i59rYjYVfd
	 l9BgyLXdOZV99DXUla9rQjO7DRIDySX8vE7LlLznjqgIsfet9npwNsJa+LWcWInY3G
	 SV1cPv18P1mc1+OfC5j1PW9mHzT4hFx140WubrSQ8AvJkkbBmFOqCJmXFL/x0LjLZQ
	 9oUWewVMI6Ytw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C985380044D;
	Mon,  7 Dec 2026 21:00:38 +0000 (UTC)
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
Subject: Re: [GIT PULL] TEE fix2 for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723664.252489.5107619218176888812.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:36 +0000
References: <20261203075108.GA132277@rayden>
In-Reply-To: <20261203075108.GA132277@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 08:51:08 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small fix for the TEE subsystem.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] TEE fix2 for v7.4
    https://git.kernel.org/soc/soc/c/05ba20cabde6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


