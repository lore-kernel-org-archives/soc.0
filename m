Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529843;
	b=t0IFjy98B7Y4MsaDcFaKzgogk4REHddWeqiBLNY2v+ZCK9NyWvkoVSCijzx5eF8T82ca
	 +3eN7TmHnklaNx+9fpg0DT5yhaRKPQ0Eji7pTnAOH047oMoXhdHwPb/Llgl4tCp0h6wBr
	 e26WmCUt8aXXHevq35O/2vPf6kZpyqEwon8vjRLx6gSDEyGgtKu3bEY0siX/CRa0MM1bj
	 uI+wGcxBv62QsdBHo7+IUGCUoml+/0LPhuIQVesOSNu7jihmDzDki+e3CfQ9DQHQxy0F+
	 i6xW6+nt4c7cH+RWvTbYs9d+j2TXer10r8jTM1lVDikpC3OvYfOpsoYuNVr4Iy7xcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529843;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=ZIfEiJ90MGbE6sUcO9isVnQ5gkiI1Kxau/JkRrGfP6E=;
	b=2h8+tW8VAWr2VuTMImkZ0riRZIgwkwsjHa/FzNHmhecqgBhRiL5TLWxWfkf3VIGT4K6w
	 rHJoyjJpZuWD4MaBEIWGnJHX/yF4UJf/n0Uj88vKVuukHpuPYyGiggjdr3krAh9Qt+KSt
	 SIh42rsWdTMJmlgECCiSIETHrJMrDCgGfC9AGEYN1BQC6NCfFJ893B8b2ePBCY1QG9Lye
	 d/VDbBUqwPczQeRdYz6tO4xsVLcNCAaLhiVtyuLxftK5uEdKRlQK7wb2Sy1M+5GwToaqr
	 2iJC0jx/ZyjtYoeGYaQCXDNNPnLq9AwiGoNf8ip18rxZ2tyMdF/+QhgQfz0lD/vCKWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpCJGhTo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E85606A323
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 17:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpCJGhTo
Received: by smtp.kernel.org (Postfix)
	id 15B541F000DA; Thu, 17 Dec 2026 17:50:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EFD1F000DB;
	Thu, 17 Dec 2026 17:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529843;
	bh=ZIfEiJ90MGbE6sUcO9isVnQ5gkiI1Kxau/JkRrGfP6E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MpCJGhToJviVuc2ntHWSAPMOqXLQUngaqzGOfuObytQcjcU8ia5hXF4oYoBvjtqO3
	 Ri6Bc+ft644RinPEQl9CkwkAaIMssXv+v1f1Y2Ive7ivQszDQzVNP9eLXSp4IzdFN3
	 t4GTxC3ZE7ZhAR4ZsDIF2ys4rp/WgMNH5q5idDJHuMeTD01hD6xY/6IzM4ztSrVngh
	 3rK8oy6t17Nn623/aa7PUpudYgX7IyLP/t239eL2Sgt4gYBWSTXg9v/XyZkeIcTUGC
	 4KF3PPOgYtvn2NI+I91OT85qyhw4/TzwuJKvjIeybDgzFWJxrVsEgdjpfWmQvi5kDa
	 BU57zrFPY0ywA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D6C380823D;
	Thu, 17 Dec 2026 17:50:42 +0000 (UTC)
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
Subject: Re: [GIT PULL] Even more Qualcomm Arm64 DeviceTree updates for v7.5
 (RESEND)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179752984149.594610.8428486600208144727.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:50:41 +0000
References: <20261216222939.1732484-1-andersson@kernel.org>
In-Reply-To: <20261216222939.1732484-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed, 16 Dec 2026 16:29:38 -0600 you wrote:
> Resending
> https://patchwork.kernel.org/project/linux-soc/patch/20261214222347.1457734-1-andersson@kernel.org/
> with new subject, since Patchwork mixed it up with prevous PR.
> 
> The following changes since commit 3992fe79694c1f69e85c1e23d2669824d0b2a9c5:
> 
>   arm64: dts: qcom: sc8180x: add ADSP APR audio services (2026-12-09 12:57:45 -0600)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Even more Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)
    https://git.kernel.org/soc/soc/c/78b2a950bb15

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


