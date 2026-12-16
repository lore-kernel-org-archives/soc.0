Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438727;
	b=D06EfTgfztVFczMNs0QRnJc2mH6hKFX3eG/QH+RxbrMdyFwr0p8Ipm3ZdbPBH/5RDUmW
	 Vc7B+9lgvz6WYe019TdaKSMt4kTwibYfRmujXv/oebsa0m6HQtrVT7BwEmFGugRguHHu7
	 b1MU9y2faIjdL/znPHO4fOQRtXl8dVvr6XZxnIdyX4BEH67TeRCFjHkXt02DVeHPRHJpY
	 0ORQiMg9aoEjiL+PNAruNAvJ2csVC9cd0LKxtW4CBr10sxjn7cBICgrvTavOrkSiXTfHv
	 trth30EDiNicDSYJmGm0lbbbtxmUvKQu7sp5d8ub27skgeYg7jAJEuUn+rRwhvMEguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438727;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=lUsd0AtoZ2A/gio3g9H68yDDqqNGkyq+THgIEf8gLPo=;
	b=MbZO8VrB8Oom/+RaInrc7wfxM3OFrMudc3Io1hX5SuTByLL7vVjZUzE5eiXfREHXDZrL
	 mpW7B+i+lkTXxA3vOEK2jcXZEwUxM0mR42x96ZV0/5Z7Bgzp13JFSINewFv35IBR+pwae
	 R3DcPmgS5YD9u2eFXLy57VQdiyTCmNfoanD+GSf+QHf5481n4+TY4yNK0ZRxBkJESuCmF
	 VISrOL7yek/54XZkEA3oXpGSmNV28xfvRUgMaUyuXC5jv1WCaOoHQ0SjDb8F/0uH6VuAO
	 Kn2oRD4glD5MeQO0+0B+K1AulsTNLLQ60d0kRbhSoJt8aANjocuLodqGzlt61ODrI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW9k8I+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CCE606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW9k8I+e
Received: by smtp.kernel.org (Postfix)
	id B77641F0156A; Wed, 16 Dec 2026 16:32:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10BA1F01566;
	Wed, 16 Dec 2026 16:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438727;
	bh=lUsd0AtoZ2A/gio3g9H68yDDqqNGkyq+THgIEf8gLPo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FW9k8I+eozCI99UZ8Fth8cO0zTa60kkOwkVh7zwR01zSf516/gaU0DEIYd3eIECAe
	 nZRbLJ7gFzn9Dd1GwgwC4Trm9Zdta8vUlN34Z9bV5uUAefXwjTSXEvGXoYdUuRgGxN
	 dc6gDMXDBSaj4ehz0UdqFAaT6qzdvUD9rO4BrPzIDFvHmaFOkqYORQhdJSI1obpK4S
	 qnokk3YfKE2uUzWSlWKZ+jbNITjluVu/+Db9yFznYR8NKCbToPMfbIjelE8qylcWIK
	 H91ToK/JY/NhX269PXfnUA94FCG4QXLgDvQnaFsw837bgk9l/Zto54J9STh2MD3GdQ
	 ROn0kwoxlQd9A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AA93808236;
	Wed, 16 Dec 2026 16:32:07 +0000 (UTC)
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
Subject: Re: [GIT PULL] RISC-V Sophgo Devicetrees for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872614.1764740.5490454522871408410.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:06 +0000
References: <eef5147c-f5e0-4337-aa16-b5a5f58e6e48@linux.dev>
In-Reply-To: <eef5147c-f5e0-4337-aa16-b5a5f58e6e48@linux.dev>
To: Chen Wang <chen.wang@linux.dev>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed, 9 Dec 2026 10:21:18 +0800 you wrote:
> Hey Arnd,
> 
> Please pull this dt changes for RISC-V/Sophgo.
> 
> Thanks,
> 
> Chen
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] RISC-V Sophgo Devicetrees for v7.5
    https://git.kernel.org/soc/soc/c/5247e4009d54

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


