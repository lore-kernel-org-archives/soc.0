Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891406;
	b=L5gxs45WRYWwHfvck3r7XQyJJGflleFukDf90sl/cjifN23TSF6rlyuytJhqAsj0F/fI
	 W/tcLRD92/s3k/gcytlhsaU9xUb+GTiepnQNhu8v6P2hMmMy/ViI2c8sJ/hoEk1S3keBb
	 MNauUuID/XZz9ZSSbmrSUM1OXzoa5P0XSpT2xWMk+VL4Uy5r/Q2vZ9k3mYhp66EoSbZ6c
	 vpjolElXt5axTkYJAkgjn5nKBwBHQtoDpeE64sHEPX1ZXU2uF/MfKeIDI6vn+xVAed7zr
	 GprdWbulORH2omEBaYJmys9jtOUKRGN000Dp0K3+Cz/CXMnbc4oQLp9JcyXclNIvr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891406;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=0uuDQGULGgGvC8pbQOk4DaL999m73th2IyaUrzVCJ3M=;
	b=Z/f2qDqdO2Fn334lQZO8hLkXjznmfQJ1SwXk0O8zSF2MDvFSk1Pp9/+EI9Wb+ZUBukn+
	 3XCCH4lRqqyqnAtoNRFoR5hoh6ecn11ZV9+eIUCqX5/ON5as/Ziir9o/a7BgiHbuGL+E5
	 QUMNZQjaSap/5HEOLh68Hcz5T9J958WhaImLKrKw+cRW72hJUdMcrseMzwNsi/TqbQkEJ
	 CEZu6yQL/ummu6bbUMUSTIfEWKy8MEeD/lxXLiDvVXGTm0fN+f9ckbj8l/x+EPa2HNLBW
	 DVO+C2QyHG3Bm6gGuM2c6Qk319JOsF7trS7g5dFwXoSs+nArXnh+qTqtKFZz4vY8xeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCZT2qLh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88473606A325
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 08:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCZT2qLh
Received: by smtp.kernel.org (Postfix)
	id 3D21E1F00A18; Thu, 10 Dec 2026 08:30:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257891F00A17;
	Thu, 10 Dec 2026 08:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891406;
	bh=0uuDQGULGgGvC8pbQOk4DaL999m73th2IyaUrzVCJ3M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RCZT2qLhfhBSTaXY85kYTb7JQz3xzXhEcmVACXvPMRlFNNvTP0uisbR0OdM5f8kti
	 Ur9fvjjgzy6nPUIrZxN0m+rqQGsXEy32lXTZdMVNi2yv+ogPvsZ761CBqESJLtjj70
	 pEz1yIJdmHMa9Ak2sv2CO7fxmKF/5PwBfxa6OvpGsrz4nw5BQ5QCncJcERBN99kEd8
	 Lbe5m0FNkMjaBnPh4LUsafpidXe1tpd5xJXamW7It0US4mrw4n9XQZvEdhHLHrCDR7
	 MP2dOYPM1Bgxq1fozpco/JRBnfFfF06RqOszY0pZx/Re7soBisYCakVNHtDgadu3aD
	 Yri8emZZAaZpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB45380AAE8;
	Thu, 10 Dec 2026 08:30:06 +0000 (UTC)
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
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179689140490.2920335.4887054752595523610.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 08:30:04 +0000
References: <20261202103853.3885406-1-jjc@jclark.com>
In-Reply-To: <20261202103853.3885406-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: soc@kernel.org

Hello:

This patch was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Wed,  2 Dec 2026 17:38:53 +0700 you wrote:
> This reverts commit f918e380449880824c415a39214b553aa7f64d5d.
> 
> Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
> on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
> This exposes a bug in onboard_usb_dev, which loops in deferred probing
> for about 90 seconds during boot, and systemd goes into emergency mode.
> 
> [...]

Here is the summary with links:
  - Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
    https://git.kernel.org/soc/soc/c/2b7dcba3ac9b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


