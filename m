Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677216;
	b=FHksMFfVvbIw1Hm49bjN3PpdvuRCffuMbK3lIK+OlKK/vK/7ZdDwD6HxjkfpCSCpOdRK
	 cTuHkWJe80TEyxC0qvs0wHGaK4bx18JeUR4qBvRbamfkWLBySX6sbIsUfJPPB0h5M0lQ/
	 NTcQulebsZXigDhCEKh6KT/oSN8JuTfrORQiiAZtUID6a6bWk1zrxkuUC7Xh+jqfoZG8W
	 JGrfOZSm8k3m6MPOJCXr6HrL45XEt7kVc1etU+t07Lp5BeYri5FbbPPErRp2n7zlK28NI
	 9dfnc549+diw0TU7WUNHc3hRhpZTsKZOt9hHMISs8/8C8zcXs/8G5jc1Be0AJk/fIHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677216;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=5nf6zA8QFhuKScjd6l0RvC3d0Vmw76vPeAXMNoaDX8o=;
	b=aY3gz7UbXg5vnDubu4ogsxS/cEe9SKUcQYXIXPiZjFPh9sdu3J62Zvyo5PZYdOkZwXfv
	 mhWHk2WHl3qbq0yq1yBmZLfjWZAxE2OyRflzZ5Tqm2ELMqRyfWyspj7ewVambKxKoU84q
	 26+Dbm0rkn7acMwoIi/Zmo4GrLP2mgYE5WrJ7WHP1WEVai/LCqvgmokcRqIGF83+2JsFP
	 ZdJY6pP+VeyjF9w821x0e4cVlC7QF1XaW7/qH0gpYQh916YSnOF+XIRbSUqXUbrf6atN8
	 OQDe7+GD6uzvuMwVlQYgewBdthl4Rnz4uO2ih8Ebkia+Y+wkldR1cG/tMYiyP1UWnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN6f8ji4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93010606A6A9
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN6f8ji4
Received: by smtp.kernel.org (Postfix)
	id 4EFB51F00A3F; Mon,  7 Dec 2026 21:00:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3931A1F00A2E;
	Mon,  7 Dec 2026 21:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677216;
	bh=5nf6zA8QFhuKScjd6l0RvC3d0Vmw76vPeAXMNoaDX8o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GN6f8ji4yOGP7WtxB8yR9/SOn51fG45naWzkIY7LNYvWP9ggA5+Qon+wcr4hwHOXW
	 E+bIDJpTd3WgAAu5DYSUmWtz6ctZdp9Ahy1/FeIbEtOyVYMUqAQw8N/mD9yRQ/FDm1
	 cEKZzMmMfDPZ0yNqzlbHtx0RLvA2+R3jR+f3NIACLMZTfnMAr6MTOTRhq62Shhnj6e
	 l6cTw0PI45GOij1iyNfILJPg05K2Zt9UTW57PBNvHHMR+kD2pQyZdaGxJ54/V1SK/V
	 TjpS5alO66qIIHGHXJ3eY6KCoxMnyysyU1kEf3clmqO+b03M0Da+9OdEyv/DR+GtDB
	 iKhtlODaF8TKA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C6380044D;
	Mon,  7 Dec 2026 21:00:16 +0000 (UTC)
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
 <179667721464.252489.2820914182174334412.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:14 +0000
References: <20261203083447.GA135282@rayden>
In-Reply-To: <20261203083447.GA135282@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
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


