Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529840;
	b=ohbyn69PAY+nnmOGAs+olbZW08pfc0CjTK1uFs9YRoGgdCT1EtqzVQX/3jmZ3DMNv9PZ
	 8ehm0dpkVIE8KvVdKxED2b2i/mOim5sNyRjoxJ+CPfy/qx2edqcgvbYYP5VtiSKLYNe5I
	 Q1ykzBpC7xkny9ekDcPQGzMtHFrifkDuBL6zWpDx4QiuivMX2LmWH+L//gVArbILUoolc
	 WTYk6QJojT4RxFHjw/yuH8/0hRodz3DfjW73cIzRazMkg2af8gTR2JzPBQ3E+SzVZDmhK
	 H7wcXAqhMyDQNncV6qJL9j/RnyyMMV9HAZQBKIkM2wPRv6W/b+peRS/vmZulvd09Rxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529840;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=AlcyZSYBTNGcKrfTqj+n4IvxP5d0Za3vQD69M2DUwc8=;
	b=kHJgY5T3C5ca0Hy6+diIe8Fi5b3x+QzIhvxpUzu6B6Wwp5QAaffVhEgdCb91/Caicubg
	 42cXa6QC0qsh2OxRfDrLzOBoGcXGhSX66430cIrfgor0fwg3Vw0QiWESpDrPq4RbFYXjO
	 EELZdVhdESv5s0vZK9qIQuWPNma29UKM746PDL9aLn7yANGDZ+C6AI7HoRt1mD8gZzMSj
	 WIwKWlcvVeAtFMdupX7BILznuijs28ZtjXI7OcvMYY+9nqgqTUUBAYSScf3OdNlqa6nZW
	 W0wMlNoAmfjIHaUp0hFfV2p+vBw6KAceuR89HTBpfCmpNeWs+l2jNGxH+zGV8axezvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEr4wka8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635B5606A31D
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 17:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEr4wka8
Received: by smtp.kernel.org (Postfix)
	id 15C201F000DE; Thu, 17 Dec 2026 17:50:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F386C1F000DA;
	Thu, 17 Dec 2026 17:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529840;
	bh=AlcyZSYBTNGcKrfTqj+n4IvxP5d0Za3vQD69M2DUwc8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JEr4wka88PnfuFCLOnx1YmHzMV5JShH9qi/e6lh2msqAxdSNZII6ohsRBD2MCRAir
	 5tVuJrR7qmTPbnqe57PFL/fLQ66JJNd1/+5CD+TBJdiBmnj0elY5f0BcJF+pXKElKD
	 HnjT7CZD7NNJ6n6g7BmlknIuqspfvpSdp3KyfJnMAj2XXSqYtmUXEDsJAHlyoHcdH0
	 ZCvNI7r5NOR+l2xld0bgHiM2yGeGYMsMf8r5gh1L09NTafWiMUefVALUExYZum0apv
	 pAf3Lzy1suR7ULErRbZmVm3YC1YX4tjMLZ1tIbYM3nalky70LkktTcYBhnTsHOqlbn
	 tWEwkpSpJqQCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E7F380823D;
	Thu, 17 Dec 2026 17:50:39 +0000 (UTC)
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
Subject: Re: [GIT PULL] More Qualcomm Arm64 DeviceTree updates for v7.5
 (RESEND)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179752983848.594610.9348877811726677440.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:50:38 +0000
References: <20261216222623.1732154-1-andersson@kernel.org>
In-Reply-To: <20261216222623.1732154-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed, 16 Dec 2026 16:26:21 -0600 you wrote:
> Resending
> https://patchwork.kernel.org/project/linux-soc/patch/20261211035529.827339-1-andersson@kernel.org/
> with new subject, after Patchwork marked the previous PR Superseded.
> 
> The following changes since commit dde0308a2f8867806a444df1fdd7e685b1c56d5b:
> 
>   arm64: dts: qcom: glymur: Add ASUS Ascent QN10 (2026-11-16 19:14:16 -0600)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] More Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)
    https://git.kernel.org/soc/soc/c/f9f44e3520f9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


