Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438701;
	b=Jk6NmBCnPckSdsp6Ab69O9TJ2PF/u3VRzeniaejyXTT6M1f+0Y0xVi0CJFSwSgtJTLXu
	 6D2itsohfxQknuDZp4SpAQ2lJQuC2yzbfgCqiRFOfutwosca/HPR7v9CTf/HJwe4s1lqO
	 yWiChPdq/c8WmCu+aS9as0aDlVExZFQuPnin3wQ9go3wi4Laa0DNG6TsV5xsdg1M2kOk7
	 vk9YX7OgczGQqHDSoDGXxyQOTP71+5qasJSJo42JZQ2866s7QYyWUyrFaj/EOtoSN5fzu
	 o57SiZB80U9kJUMKHkD9LXgO+NDrENMx4DDnp1lus4/nl0LgQiPRVuwUUqvwrqtnkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438701;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=7toSnou6KRNPexNPyQYwH9GQXpWXY0kGv0B1mq5/oCw=;
	b=qEm4wyj0YxjeDW4x/uB5l9HD5JHPz0M1Vlr9ZElrqYBlqSzC9CP+6CCyJ9FrmtxsxGFK
	 ToiMnPAW/+Uo8R6f+pCb9pNR+9IBs+ZnAJGPqY+GRH9enKH2ftoUiv7covAPHSkNweJA4
	 PqbF8nRFRhT1ixmb/H3mABavAD5faBNTdWAwVKERK3SepsjhOAxEOyd+/AEFHFkl/ujl5
	 1qB0HKnsGVplck5qt/7vLXEVRioojP7NtJtgGQlEMncEuk+kx13Hw5z3/AL8LBk+IeKqt
	 QsFzo6R92XdBdmPmxr+JEZNsKium4fJRHYISmDJ692nSUsk5iiaNvloL3ffiYzicc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPRaIkzG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A7A606A33E
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPRaIkzG
Received: by smtp.kernel.org (Postfix)
	id BA87E1F01569; Wed, 16 Dec 2026 16:31:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41A51F01565;
	Wed, 16 Dec 2026 16:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438700;
	bh=7toSnou6KRNPexNPyQYwH9GQXpWXY0kGv0B1mq5/oCw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NPRaIkzG7iyAW5poQV+AlL4bBuQJgUm0oCn10EDoIu/5eEumDR2AYr7QdmK8XdRFa
	 AFIHFw1tNTAMqdW+0Xzf7cGVvub//vaOT8IixuSdRA9xWbNfe2iEylWDvxeVeNQ6qu
	 ymp47V3arqJHtYT959a58PAj8mQxyoObuMR94p4yBkFzApivIPTS+DnmDnui7L110j
	 K9U7sPv2SQlavODuGLG1SNYL+RCfPjJbMyXoRWBwA0Qiqp4MqFL0G33jnln3czIf2i
	 wF9F7FJvn0QkHMYuobRss/xHg1tgZsZNALuPtluFmHyz9iyrxohq0q5vdibkJoOZoA
	 RIOtsfnO+OYHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B0C3808236;
	Wed, 16 Dec 2026 16:31:40 +0000 (UTC)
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
Subject: Re: [GIT PULL] arm64: dts: imx: updates for v7.5 (part 2)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869914.1764740.16738613440824348974.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:39 +0000
References: <20261204201617.2057112-1-Frank.Li@oss.nxp.com>
In-Reply-To: <20261204201617.2057112-1-Frank.Li@oss.nxp.com>
To: Frank Li <Frank.Li@oss.nxp.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri,  4 Dec 2026 15:16:16 -0500 you wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 703836f46e57f515e81fd6da4dfa1f1cb0563d76:
> 
>   arm64: dts: imx8mp-icore: add Engicam C.TOUCH 2.0 LVDS display overlay (2026-11-25 10:23:01 -0500)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] arm64: dts: imx: updates for v7.5 (part 2)
    https://git.kernel.org/soc/soc/c/a3845e1622c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


