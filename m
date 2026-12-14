Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246176;
	b=FppZbwMfQwLEKPjVQCPLgq6gmkXk4icFQiISk1zdvchpFwc2xwPeiCHyEHU9a38MX5+X
	 jyJyuNdEtudRvLIzrikxQIKvUKTh1M1x194ldH8OAF6RMd+TP4I1HI4wlmQ8zgYHaKGgl
	 tDtoeizGwFXl0t9CHU6WSiDskBfmGIie5Atl+5fGiiGzQG+obFqiQnseJPIDmSA+6J0JP
	 8QxpPgN9C7VczE/jvx0Yu8i5HEA6TblZOtnBQRywvSX5G9tZIv3Dz5L1utXfM2f1pyl1d
	 vgP9yj6VUHmWrAHn3L/42jpTO/G1z3yBNCf4QkFYpwPETCaog56H1dck/JV1x+Ow/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246176;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mpW/HkB/wF5nkOyGi/kAPY/cMxSq7g3EQTAdRjW6yk0=;
	b=x+CWKAM4IdjR7f6xz0Q/l3mNWyvYeF1wXkueO7LOYg6CX338VKTl+u7WXQ5m1P6LNQvw
	 cSyFFppwBURBdA0AohiTwFi347CShDLg93dC+0VbvLv5D9E7NvFnlEH8T3bHSYhOE09Ko
	 OLwsEYkmWv+YdQNqFqftdnjr//iNWwwYKQ8M8MugLVFYPZcJdnuzi2Mw10uDo2GEB9Uy1
	 ieq2IBdInw3OEapqJBZBzLENzou0VrfB/ZsH+8E1I0bEvc2fzjsHkp6tqFsyHGYt3cSvQ
	 mK2qyzoejG6rEMGz2SsKHbvsXdJWyn6tsrz803cFe7boq8K0DKG+EZL/omoBgt+5klg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b0+qN/Dn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBC5606A31D
	for <soc@lists.linux.dev>; Mon, 14 Dec 2026 11:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0+qN/Dn
Received: by smtp.kernel.org (Postfix)
	id 6BBAE1F01564; Mon, 14 Dec 2026 11:02:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90A71F00936;
	Mon, 14 Dec 2026 11:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246176;
	bh=mpW/HkB/wF5nkOyGi/kAPY/cMxSq7g3EQTAdRjW6yk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b0+qN/DnvR3+S6O1eEFZA6UOWIcm9NwaJUix0EmY3kOfLqeiUI+twLCueQITrD6A+
	 laFXgf2ROLwdKz603SwS1fJ/7Cjmh6geoKR6eyAvxzBEXNu0Brci2T2mzNSp6D9og5
	 s7cHw1PrDw0PcUnIETV+Ej7vHDsI2MfEY4PJC6kJGCAvInLifjS0ZJ4kupuWAQpAvb
	 rzpFDoTK12C5s0ukheX8Uh4zG3JbwnlbJON683jti73hYe2pxKjnBa+hi1uoP1NMgu
	 1TUfDCYcd9FgfrXDPr5VjDyBJ96smOvj4sukkUkIf+5B8uhMGx0j7qTNKtGdh/Bdnm
	 UeUmpPhwRdzjg==
Date: Mon, 14 Dec 2026 12:02:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: arm-soc <arm@kernel.org>, soc <soc@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT,PULL,2/2] MediaTek SoC driver updates for v7.5
Message-ID: <20261214-emotional-gainful-buffalo-0fc0c1@quoll>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
 <20261201100951.13041-2-angelogioacchino.delregno@collabora.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201100951.13041-2-angelogioacchino.delregno@collabora.com>

On Tue, Dec 01, 2026 at 11:09:46AM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-soc-for-v7.5
> 
> for you to fetch changes up to 51dba4c52a1f7c242e9ce73187ec69254171d77f:
> 
>   mailbox: mtk-cmdq: add mt6572 support (2026-11-17 15:26:32 +0100)

Thanks, applied

Best regards,
Krzysztof

