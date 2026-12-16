Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435025;
	b=PivwsSh9aqLL+6MQh33Hj1VApAsptlqQQRH75vA50RYr8wTcquZfhiPoMs53Bj+1fLMn
	 k+hyp3it+wmtsC+jhrPhyv34tcqrPDCboLjXFZ0T+v+UjkRXu4/rTZqjWDRJ4elUPa36n
	 QgdD9JgiHxM45MeIlHagqENS2uVSjEQNmftsCc9W1qF1ddgG2OHykUIxrUiOJBQ9Tn51b
	 idQ9tFyhJS4frVoeDYiHPTuxF+D3QU4EMdlFYFp5IDvWtbeQs8TntVlKUPOlyItG2ky4j
	 5Fh4Cv7K+xt+7OPF1c8EaLa+eFdOPqidasTXvG/IrGxZf+e6qbRU+sbmejKgQKRWAxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435025;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=MlQoX8wBkPAvqUNvgT9sO76r67B6J5lgi+JkEoTtIVQ=;
	b=Ox/Q1nXvztM8y2+Arw8LGiAF/xHNLyRXgMY+sRqYgi8z5fDWLNEIaUDiLs+C0oBDZtE4
	 tyJVuP4+JsVaXCjgNCBLCA5JTKlz/xHeQqR+O0lpZEKSi75HaKrBzUDGd8do410It7Fv4
	 cy7KViBpX9C/SDTqvECif0YDAuG3VuwPBHQjzqb/7uH7gtpuOajzepM5gseFwSjJKpAcv
	 FnaAnM8ZrL2l+0SMWZDHjhs8yp37CvMOMbNFVtnivap02ctlBzQ5Vf/HwUomC0Ha6GRD/
	 ma06Fs4Tsxexqqdzf9o+9xwxXlBrgUiypq2FEVNkvVRLaQy3q0jNYb1DTZb5JWqm/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCEL0mha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56479606A32D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCEL0mha
Received: by smtp.kernel.org (Postfix)
	id 483871F01572; Wed, 16 Dec 2026 15:30:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317041F0157A;
	Wed, 16 Dec 2026 15:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435025;
	bh=MlQoX8wBkPAvqUNvgT9sO76r67B6J5lgi+JkEoTtIVQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fCEL0mha4ZDiFYHAAtP3SNxdEwO/4OD16oXIP6gZ+Asxq3C6axPlJOSrZDWqlWAnK
	 c+ALatAya1nwkilzy414Qlcf5aXpCnfINyT++jm/xPaCKS4+ZixzaS3AYC+crlYTEP
	 16h3aIcmwpSqPVO2LAIeCz28rSDlvPneQrWlTrkJSNcytxLnmxnrb+oKAlBa42onGe
	 FRTf+uxUiz2LFeWHMnQaPYJ6/aVhgHYHWwErCVijN0onfIjJAAhE+Jn4HsZfhwEOrH
	 tTZOhjZXGWa3s/q9gu2QZzEBQQY4oRP//NawNIp7lNPmaF6tkgs5t7Lu1ab5IuNDOc
	 fMvCagDTBNcCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C63808236;
	Wed, 16 Dec 2026 15:30:25 +0000 (UTC)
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
Subject: Re: [GIT PULL 0/2] Renesas SoC updates for v7.5 (take two)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743502364.1240647.3260581148904095972.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:23 +0000
References: <cover.1796654055.git.geert+renesas@glider.be>
In-Reply-To: <cover.1796654055.git.geert+renesas@glider.be>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: soc@kernel.org

Hello:

This series was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 15:58:30 +0100 you wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> 	Hi SoC folks,
> 
> This is my second pull request for the inclusion of Renesas SoC updates
> for v7.5.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] Renesas driver updates for v7.5
    https://git.kernel.org/soc/soc/c/8967a4cfb759
  - [GIT,PULL,2/2] Renesas DTS updates for v7.5 (take two)
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


