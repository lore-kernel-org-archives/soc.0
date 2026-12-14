Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246429;
	b=5nFqfF3dpRGRvaCHo5EqAyKTnG0jOZ9NiAtYKFap9UGVWbVzTV99tK5PCW8WiQLoAJJh
	 98KeipcbLkjymV1t9cJZFIpGR0QOCbx552anjtGiKdAeZA5n/1qyxoEcZ11LNZsAlnLnB
	 vmDMgNiKgMcg8CiUtQmj6dY/lMdKSrL20bANcPVFmeBJudDIijDcaksMlXtiNm0R644d3
	 zOfOwpIBSkyqPxdhuWJ6qoW03y7fQV6GNY1reBN6bFk5j0jdGm47X7fkhfKd05pls4dok
	 p73F1iORhdL/YwhRELkosp4+Oid8jzg87yb0AexUFmHxdQjnCPNH6ia4gpQpG7KeQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246429;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dY3gsewRBRZrFnUrDBp51Ttk1YNWMH8gp9UGDVFkBuw=;
	b=wJMl3BEOr5LnZmqFuGVLZML55fItdS0BKaP7ILzfVL31r/trc7wyKnfAQ2Bn9gC7TmJ1
	 1QTlMukQOKwFup6zFOG7l/nEcrbWKbjft8NkLchzLl1iObPjyvMB0jwHaKEsPfATBtyrD
	 VcWyKkh3GXihvbDboztcsm5OKIG3GxJDZo2xuwaKcLxR1Fl8oYDzxgst3KVdXs23TeotF
	 RVYhjxsN4biOZSLYOnxlKystfbwOkiAM6J9oY4A21PIsSoF6ZfjwlYU/p/XAeHAPA0Rc/
	 +JX1vQ5ignB2m++rGs5XJUWHwY+c3uVaEMXc4HED/m/zmwIu2iytDMEUm8IgMu8zMVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPfFcdIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D8B606A31D
	for <soc@lists.linux.dev>; Mon, 14 Dec 2026 11:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPfFcdIl
Received: by smtp.kernel.org (Postfix)
	id 0B74A1F0156A; Mon, 14 Dec 2026 11:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F201F00936;
	Mon, 14 Dec 2026 11:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246428;
	bh=dY3gsewRBRZrFnUrDBp51Ttk1YNWMH8gp9UGDVFkBuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SPfFcdIlEdCafqWakrWJYx62F2MHwa5p9tCk3NmSwoXf5olG/arbHOARuEORJOFZ/
	 NU1y7v9VGlf0JIg7Ut6hh9nytfEuTnM1ZpTTp4iYyEQvpvMHltLHZ1U1tMGE5EBgHk
	 Smns6NEOkW7mzM9glQRVnJzuB3q3JIIPRwPzCmChNmiDL5oG5Zcv78jkXJzp94qu3F
	 6XDUPYxDzbiGJfFrOHTfX9BmbkgOspTUQ7HTt0BmOLxgFJCpcQwnuOKtWcyOqAje1U
	 9xRNmiiyAmg5gmhuXa1Asrpm9Jd9E4VZp3nPeaCsnA+nI2NizhWIHY0kJUgKNt8hNI
	 XJociQ0KPLhpA==
Date: Mon, 14 Dec 2026 12:07:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: arm-soc <arm@kernel.org>, soc <soc@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT,PULL,1/2] MediaTek ARM64 Device Tree updates for v7.5
Message-ID: <20261214-pompous-kickass-shrimp-3dba48@quoll>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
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
In-Reply-To: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>

On Tue, Dec 01, 2026 at 11:09:45AM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-dts64-for-v7.5
> 
> for you to fetch changes up to c9b3683042200620c60d4b89c4a95628f676d9c4:
> 
>   arm64: dts: mediatek: Move watchdog disable external reset to chromebooks (2026-11-24 15:28:36 +0100)
> 
> ----------------------------------------------------------------
> MediaTek ARM64 DeviceTree updates
> 
> This mainly fixes a couple of issues in the currently supported
> MediaTek SoC and device(s) devicetrees, and starts adding some
> support for one new machine; in particular:

Thanks, applied

Best regards,
Krzysztof

