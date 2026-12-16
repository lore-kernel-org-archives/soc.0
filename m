Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438705;
	b=3Uw3yQqQq0kKplTI7ahJQI9LzHbwCFAPCwZQ/8oviDuvvOMPGLiPhYUATH9UvQGheHVA
	 0Y48VWp558G17xy1yc/EC4HW2ER4T0W5Mo1myJzRcdhP2bLCyNRoXa9ePBTJFRLWsBnwJ
	 YXh/Xcb035+92Li+VXbGLqaObslc+71oxRNVtv/hGioxpnkgPV7aSKg9P2o4WyAx4Lfh7
	 51zlhTK3gJhrmg9NqqweeqqEZY8juZPFbZFDZ8NSa7jjPpMkePtL01uD/ce7fU31jQKAh
	 r/+PuVB8bzb8RFrXsA3GMzUg++x7SjcTsQ08qqWSHi3DAwwnw0Djk24t0HhjdK7l7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438705;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=oca0PwAXyA35zUWAqZgURAw+MRf2k89n1o+XlV7LnF4=;
	b=JFuo4K48sVTS7Uo0pW5RqXR9GZjhW1Kc0cg18HZS4ySSKBH4ysoJKhadZaWOYX0kpl6x
	 poH9MnsLwWZMjiV49Xm8cHOjTeOSDupWro5Va4OImXpuTxGKJC0dtzYWqPDgVD1NYMRxW
	 +VEIZj12KmxIEDtnmMnMm/moBEqVo+c3GATLQ6OyOxvkD+NPpsdCd5ABlrVOyw0emkuP6
	 A77GQ/uhN3fuK9v/sp3iitspwgk9HH8sN8poqzpvg8fuOjasqty0Av777TafViATz251j
	 DmPZuen64PEi7xbCaHimIbp6dl0/4HFmurLF30m4jrFc61kkBiY+pA4dPmWx3kArr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlDABeng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEEA606A321
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlDABeng
Received: by smtp.kernel.org (Postfix)
	id 3FD0E1F01562; Wed, 16 Dec 2026 16:31:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2857B1F00936;
	Wed, 16 Dec 2026 16:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438705;
	bh=oca0PwAXyA35zUWAqZgURAw+MRf2k89n1o+XlV7LnF4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XlDABengutBMGfG9L+53KDCSHknhEMqsOHt2KV84pUvGhNszpEXURH9K0vT1f71Pn
	 MKHS95EKJOb4zXw0cZUrH8bd+X0jFDuG53bs/2fp1TnVJGrz9lUmxFgn5fSW+Yol4q
	 iqAOn8ef9mJAzeIHX/+W4WCpIPfbpUqnZz/LoVoa8KE0f+sosuO4N0NN8gwRXMnewG
	 BevzVH9k+ajAezDcTK+KtBZisgr+0viqnw+oiohucTEYEaG0tr1rWbY95pLPK34zHf
	 UJmoViKz0ayAFB80j1DM1TMgfBtaPIgaqzTFWDdg57xKeIzcl13YWjeTnZu80WcDuG
	 h7mztictJRrwA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA3D3808236;
	Wed, 16 Dec 2026 16:31:45 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: dts: ti/omap updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870364.1764740.6561698952264187994.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:43 +0000
References: <7h33s8onn3.fsf@baylibre.com>
In-Reply-To: <7h33s8onn3.fsf@baylibre.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 07 Dec 2026 12:13:04 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/dt-signed
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: dts: ti/omap updates for v7.5
    https://git.kernel.org/soc/soc/c/41d8d5b682bb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


