Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218982;
	b=VYCg37ja608lVNAL8Q4VQqu+L+k7zAVeNwFZDvEWqgduzFU9qtTxugVaoJ0KrIXiDEz3
	 vX6bnmUtf0ZLTy6zC39v8T0O3JTQ0YkMDjPzXg/fu2VMWZC7ntvO2c7O+qtPcFfv/8Bpe
	 Qu63D3pYgLQkmajJ9LT9TBtr/AY9srs/ZjF/uQQvdzHW34vfurbKyIOJzTHysmh8wiG5s
	 Ta9v2/zFAPILYa4oxRh3QqHBgy1NGlJu8FfX8HU0A6yGzDQtu/UHsM4PVXbt11APvW0JF
	 lu13UP1ITyosVbEV1onNV9xiKUUMW/t6WK6SK9uPZvcbpQjfkctWRhLH19P0vpeb+EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218982;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KEGlzHsgm4bp6uXcqlDEUutQB5EsHioLLsyYJpHPEbk=;
	b=D9SwTUSV5PMAvkG22Vq9HiQK5aOnrPhtobyK1+VFpqFIRjPjhuV+FRhnfwq4aA+EN0RO
	 uol5vwlN3fYYd1TiLu9MFnJx+ldj8cCzKoSGaH2gJs3Eh+BHDZBfDFNVYz3Dm3Ko2wLng
	 e3uNWBii/aHy0kCLclOHXlbjaXdGQVgB24Cz0TZfVPqmxM/ie8eL9ngNQY1oBAYmalelV
	 r7w4Wz7OaSNRJmm8EKij7UIhKUgKkyoySuqpE9Pjnd96n2A6jxZ2EBPCP7v8JtfzwGQVg
	 RpyPlS7NZxFI/sY8mt3mS04qqiT1Mh5EKHQC+s6Y0W3EwYfpDKd8UMFVdq0PIuyb8tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na39v0OF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C02606A31A
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na39v0OF
Received: by smtp.kernel.org (Postfix)
	id B58031F000C1; Wed,  2 Dec 2026 13:43:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5881F00896;
	Wed,  2 Dec 2026 13:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218982;
	bh=KEGlzHsgm4bp6uXcqlDEUutQB5EsHioLLsyYJpHPEbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=na39v0OF4W/l8Nfw4pGCmYXQ6o0o54pw5/S7yqW0duWCHwgwCdObFpXZRL0eYErYQ
	 9ZXPk6OL4Qrx9xcLUxoVwzGnXEueKU+zxdlmGIIwiDaZ5fdlzU7XwrO9IbzsFTYHhs
	 worY1mLe22KENRmaYLRXJgleQPcsZudljupnjrTvZH3nehFeI8DfgYH8m1RvQwNWuL
	 65+Biw83vWsXg08oD7Q5n+SChb2D9DVfstu1BtxfNV3eB/Wt1CyfanLyf6kdGOXUx6
	 /voDiMULPVrBeJwl/VuFbd8g0NFxb7VXSD0uv6rz9CfWJ8EpRFCLRpylQGdbLZyUU0
	 0QqUKkfcwGzgA==
Date: Wed, 2 Dec 2026 14:42:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, hemanth.selam@gmail.com, hkallweit1@gmail.com
Subject: Re: [GIT PULL] ARM: soc: imx: cleanup for v7.5
Message-ID: <20261202-unbiased-raptor-of-awe-b6ebbe@quoll>
References: <20261126153054.1022080-1-Frank.Li@oss.nxp.com>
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
In-Reply-To: <20261126153054.1022080-1-Frank.Li@oss.nxp.com>

On Thu, Nov 26, 2026 at 10:30:51AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-soc-7.5
> 
> for you to fetch changes up to 8cb3211effba221890c15adc80d1d49da5c0947f:
> 
>   ARM: imx: fix typo "interupt" in comment (2026-11-25 12:21:07 -0500)
> 
> ----------------------------------------------------------------
> ARM: imx: cleanup for v7.5
> 
> Cleanup:
> - ARM: imx6q: remove unused header includes after KSZ9021 PHY fixup removal
> - ARM: imx: fix typo "interupt" in comment
> 

Thanks, applied

Best regards,
Krzysztof

