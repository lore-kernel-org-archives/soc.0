Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798434384;
	b=sEqd64wu2sP4BZqfZ5tWgzKKqxaZ+maJarVzCxlId2qJrCGZFI3zOb1QJxRldWnRoivs
	 22Q9pP4mxdGUBcjnWlDyOaiflMriuG0Nn9sgz/vXxdQ4IqYsYmBO53T6DVMjNHBQaxMdl
	 Y+JBw6M/tYILtFlYv1zEqJMqYfThbkJfDNQO0s+n5uQxJGfTsJcttUuew7U4budyvT+6n
	 SVEm62aY4VGwqj9o5OyEV+izPmZNpCjb4eSPpe+Q3risoHtfx0vK9Kbfl8RsbE2oWZTfg
	 Dbg074yBfBvyFErQH6RBri+7ePGdG/RAWasw3erQwbtDx18t6OiNuWh6kGFFTQEXIrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434384;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v9QR9cLvPBntbtdwtS8O4MhjHPMcC6/WG2gVfEECYog=;
	b=N2/9UGBIb/YQbj/f6zVMw28AOPsd7tCns139AIjMr9fhkbzRLSHhphkzXDmCFN3ZZWlg
	 m8O049qBRds0hniiXVomNbNSr/nPMW6blurc7WTYba3jLdE2NpWhAeLAu4QIqW35Pbg94
	 AAiNKDUtKkk0ifGP9VJFlJlDsqvd4ZLu1fxwHGhiQAJ55Ppu4bi7GKUteSBgbJDWoaMb9
	 XF0DknnsMALThRvZB+eK3StUEI2Ym16Ufe7+OX1NvD50SX6Yzx26Q+lifcwwGfFGkH+qc
	 grdI/EcHsRqIDTzpZCyg3L4Q20nEuvdDgI+nF2aUdd8wlKRx+fG8LcfFLKuJQZhGV1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B203606A687
	for <soc@lists.linux.dev>; Mon, 28 Dec 2026 05:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76
Received: by smtp.kernel.org (Postfix)
	id BE7E61F000DE; Mon, 28 Dec 2026 05:06:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=136.243.71.142
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798434383;
	b=MRDa/y6juaBZbz4tFk62CMBM7GyFlrNKNjVuo7vmyvTUYskKgDRPYosNeVT006tCfz8D
	 XTQZTeUAGdwMpjbb1cL5Vui6aogzHzNvBTace7n5AfmhFCg9gSjGzSPJJaUbk02e5P4kq
	 zvSNa8GCmTqnClveJhpOHD4b/KTxomOA/XtwQmswoFq7glu7+y3T5GvKEc54tV+Za3IdZ
	 n0P2ztZ3U3dixorMVIXGSEm2H+02C9MBfAQ8LIashJrcca/IZkXWHhSSPbwNFI+p/UrDT
	 nDW3pj/UMyOfHQ9L49yxV+f9AZsZ/d/ia8fn6RpUZ7aBkWgbjTKI+dCMr19eX1Hdhfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798434383;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v9QR9cLvPBntbtdwtS8O4MhjHPMcC6/WG2gVfEECYog=;
	b=1H2fbXzHQcjJ2bkRPFcpyeNrHGSws/Unpuq/3uY1+GBCcWRXKYICBbfp4M84OfMsBnzh
	 s9d5Rg00puYgQtsQd2v7nDUVNqS+EdxqbrNJEU//PXUaqiNzgx8/zrFOK9Gs2qnv792cd
	 iuX4eIi8bcKUOkHTRx1qp/8GqKKlBLdnItBSlAIWjITjfkfMX0EAkyO03AkMrJwFjyfJo
	 hFNp47DmHVp1lg9nW8MwL3yZ3h4KGEx9bTA0FmXl7ouRgsl/bkcib/lQnz9/oa604/UrX
	 1ngzWWf3xqQj2RblkPdDyeRcvGhIyQT6Q4DGCYCglBIu8+7PgBx3qwyqTWjftMX5tVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76;
	dmarc=none header.from=dominikbrodowski.net;
	spf=pass smtp.mailfrom=dominikbrodowski.net;
	arc=none smtp.remote-ip=136.243.71.142
Received: from isilmar-4.linta.de (isilmar-4.linta.de [136.243.71.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 462A81F000DA;
	Mon, 28 Dec 2026 05:06:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 462A81F000DA
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=dominikbrodowski.net
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=dominikbrodowski.net
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dominikbrodowski.net;
	s=k36.isilmar-4; t=1798434373;
	bh=vWANxDHxmXYdrM5Tz1fh4HrDOcBp7pXwxNvhCaLMjPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=l5nhsW76/6nvlVqNKdhTJ4IZMGEegY40sBiFjatRZ97tVzNd63ZrYCYHjXuCb8tUN
	 SpaRfO5CuZQENplMh3k3x9URqTAIa1iAHE6ft09UxoThZ5Els02H5kPdc6h3P9TAt8
	 L2MlxQ8EHXzC7kPMq90MpcFW918wu/7129XDWOpeofQvrmKINCC8pkCCuAbp+JC/wU
	 CQAUykAaGYVRGfx6z0qm+wZn41yaZE8fQkD+Ssi3QgNbThc4lVpg8yHZrVo+T8jIy9
	 buMRU13BcQhLI3s87zXnhsU5Ehb/VVA+N/xZ+tFcqW16v/XxHfr/Jp5rsjbcN3Xt42
	 mOKBDj5ftXILQ==
Received: from scops.dominikbrodowski.net (scops.brodo.linta [10.2.0.113])
	by isilmar-4.linta.de (Postfix) with ESMTPSA id F3A8D200ABC;
	Mon, 28 Dec 2026 05:06:12 +0000 (UTC)
Received: by scops.dominikbrodowski.net (Postfix, from userid 1000)
	id CC02996001; Mon, 28 Dec 2026 06:05:50 +0100 (CET)
Date: Mon, 28 Dec 2026 06:05:50 +0100
From: Dominik Brodowski <linux@dominikbrodowski.net>
To: xingjian.du97@gmail.com
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Russell King <linux@armlinux.org.uk>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@kernel.org>, soc@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every CPU
 frequency change
Message-ID: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>

Am Sun, Dec 27, 2026 at 11:38:43PM -0500 schrieb Xingjian Du via B4 Relay:
> From: Xingjian Du <xingjian.du97@gmail.com>
> 
> pxa2xx_pcmcia_frequency_change() currently updates socket timings on
> CPUFREQ_PRECHANGE when speeding up and on CPUFREQ_POSTCHANGE when
> slowing down.
> 
> However, pxa2xx_pcmcia_set_timing() obtains the bus clock by calling
> clk_get_rate(skt->clk). During CPUFREQ_PRECHANGE, the clock transition
> has not happened yet, so clk_get_rate() still returns the old, slower
> frequency. That leaves the socket programmed with wait states calculated
> for the old clock, making the strobes too short once the faster clock
> takes effect.
> 
> Update the socket timings on CPUFREQ_POSTCHANGE for all frequency
> transitions so clk_get_rate() always reports the actual post-change
> memory clock rate.

Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
instead?

Best,
	Dominik
