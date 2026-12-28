Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476878;
	b=MvalU58lThmta6b5FgEDzowQrR8x8txGMPmJosKNyypkDS/Judt0mWYvDZQo0nrchi00
	 bLDbkGELQIHBM/wj4NsgTqcoCPLWYuMFeHpOYuhlKLZ1U0z+L7h7VntDVCeey64YVYDhx
	 zSNAy9H49gVlnVQHVXbSurM2eMN7FusffrU2Gmi+oNuentCN3k2ZQ5a+q1zaBp0F3YhtD
	 Os1ZszxEB4s2mJmguC/6Jo2QNxdYeokPLY/d4wj2tQoBIvZ44SR/GKSNv8KCspgpISrWN
	 gj4/+RXzgRU4G8OZ5knfenTxKnDlmIkZnvaC/o2UOB79GhpMLXG4/9PXk85ZVOjwbSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476878;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Transfer-Encoding:MIME-Version:
	 X-Mailer:Content-Type:X-Developer-Signature:X-Developer-Key;
	bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
	b=FJXKUPgBnUl4C3bpu64R6/xeEjuLxMqWgeAqr927/ZPWp3nr4DSDTFxOJe0nQA/FU0Yo
	 cVSb+EXChID/DyBfdsPxs9WntBZBNJEREMs2oEWmxqMl6GzDfsItUSqyK0J6fkdDV4cfb
	 h1Ge9CqAmLZuDtHuQ0WrU60ZUFeLhx8Uj4pFNkg0eX08mPLKA9IAzUs1xir/L2MsSSsEQ
	 NerEcNQ6mg3y1+x/EktYFUb+NKSItbEZYE22fHC2cWW9qv1nZmxG85XsaM7gVSM4PX3Wr
	 EHHUmY2+asPZ7vscF8PC5hylxPt/zdjU14+qK1VczUlFPU1OCZqNgDyqYti7Nd63CbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qHPIe/nW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC07606A68E
	for <soc@lists.linux.dev>; Mon, 28 Dec 2026 16:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHPIe/nW
Received: by smtp.kernel.org (Postfix)
	id 4F4361F000DB; Mon, 28 Dec 2026 16:54:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798476878;
	b=aA2CggWfN57UNud284Svr0LGs1BAC2riiwqckKdeFbHikKm+ZahLZPV6EBZ8SmElzJe7
	 Qs1zPGjHdqF1gJN6CwtziQI63HSqbF9dgamnpxeLu9NpnHjSMCWjAWsdDXZAdynvnQCL+
	 zhPa1p20XOd1hbWXRGhFEecEFvVE373+IArLBOwCQiDtp0dEJuNfSK7fcqbuzICGO9P5m
	 +tw3+E4ngUiITCDUD2c5Dj9lGBIAXEiUIxOS80ekUzvcFIiaFTrM9yQi5qgS4KRgPIkMw
	 obaeRkiHHsIvzOkTeIGtZHcw5VG7TDoIvicpsNQkegM2py+i3aGSSPYd7CcQiSyGS3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798476878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version:X-Mailer:Content-Type:
	 X-Developer-Signature:X-Developer-Key;
	bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
	b=I+N0BN7MtTscwg+nvFLDjc0zBfpsiNI9/vfThVaqUcGG3rBJQNUtibA6yqWO9nAxTT8x
	 cevWwDkkuaDCSwr25CZZkogRNzAIhMKnlUdeqkBTSbYxQt6bxxUOvUfyGHuRqDDten4ZN
	 80U5l6iqTytwlOkavR8yYzyVE1suA0eOTcnwgZmqBLLOnlr7sFI7j9mW3mBF43Y/wmy4b
	 yQTSlrbqDJT3KMxv+umByxFQiaz8ffr1atTcM6Ga5+s3MPEepKlFUOpfgbut8janbrFHY
	 Aj3I6nnBb5Ftyaoo9iG9PMFHP8f3mPq5pXv0C9zuV+onDjmxKy5z2F5Gi9l/4yk2LBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qHPIe/nW";
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13FF01F000DC
	for <soc@kernel.org>; Mon, 28 Dec 2026 16:54:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHPIe/nW
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 13FF01F000DC
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-953962ef897so540388885a.2
        for <soc@kernel.org>; Mon, 28 Dec 2026 08:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798476876; x=1799081676; darn=kernel.org;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=qHPIe/nWvVv1AQZMogi4Iacge6afC64OGRQ08mMCEHnMfP+xvr0oto5F4cSLGKqiv3
         hsx26/LoXOnIFlkhNQ6n6DkMzXPH+xMhIIw4aBeWA9hk4TmRGxsjPQ4NIkQu2q9GEPTb
         25Qf0GBclfKeZvnMIVtHzfRrUlbO5V+ZtYThsBENaS8iMdZqaS03/1I/DavzwSSOnAKk
         XyfLLJzATapF+RKe9qPjNCmsOum2knk0o3ywyVptZv2TBgonwir58pbphHZzowreihUo
         EDCGuUNuNvXz3i8O6pUUgzrLa+8zwO4G6InZgL47hThp7DId3jIr6nVDsi3UYABaEqXa
         euaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476876; x=1799081676;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=PIjZp+uisHUrN7vporAFM6ZKYQk26eHiJoXdlogz+fTy6wMNK/i4AwuaLDuqPj/AOD
         FwDUyuov3N1k7HK9Hsba/4n6wMlc9NROJm1sH1XpCScxR458CMNFii0Gs52+MPxgtB4J
         0jHRA9dS77zE68QRR+0vf0PtJNYXP0znTjTb/bSx7lYHt5MNCDwtQ/icHcVN/5WDK1z9
         hgIvjtcPRrTLzYIDHjj7JjQCs9mE+1gZk3B7T15pg6rQXzDBgiQ0fnZfL80jtqcLB/lS
         ichkYtXiAJ+YL/ftOOG6sI1lBluSKBm+YzQB8EWwfhyGFU2Ade9n63MevN1ER2owSZE3
         hCVw==
X-Forwarded-Encrypted: i=1; AL+hErELYlxMAZgyPN4eVsof90/ac1GP+IkEJkiR24o+ANEV1qYfVOa79ItMB5A+HZR3pyRoQGg=@kernel.org
X-Gm-Message-State: AB4q+uGxb1YXxOTr3ZHnL42HrAcg7r6YcddkO+tlF9I7cGWAmo3ajMGt
	sD50z2fQKok55u67MhyzRuOgmViN4S/nzHV048GIHKPf03tQI3VYwhok
X-Gm-Gg: AZFdTZfG8dE3v2ocBSy+zxerSh/gpl4SF8cgdyLQIlg3YtI/oy0K0tA3wFGto913cRX
	GWzLo0L3RUh6u88xXwhWS9ZmCZSirmA0iPNtrTAXf0S68yIt7MGGSIzfOCdHSFUQXnf8OSDTECd
	qJcUPF/8ogFbvyr32xgwTH2koJRBVm/qMwmcjDxiP1xi2L09lK+Rnx8iudbjCkNoqy3R1qIa0TT
	xIUSyq0fxcWB4A+vpMMSLWdSWM9GU5Fid2UiCrHsvs661V0IVlxjjUJHlZDyPpKSfjKFKMoC3F2
	GfHNOwK4/FGFBbWM4xIv0atdaNKbQhjTtcBMRtTp6kpd/hiuEhw8b2VaeEWqbEZ/YVHez9MEpHO
	wfWvF0vrCDXJQ4UyJlnqkOYSq/P/TDGWJRwbIV/jE02dO2nV4SauUBgN9/cU0jx+6SV6D0YF5dU
	BEL/EZUZrp2tiwx3JpcHrLQwm4tk2sLe1MeSNOKFQOx4gW8oK9HiIEYKl4UHzpln0BLw0865ras
	yK9aJALlK9hvmSaZpqEAZ2bBz0pHDRTskVXs8mnn0XdpV5u1o1AvR0AH/xIBB4Ed21Lw/a299lq
	RHctV5x0oRbPSgXz/b0V+kiNoFu6cm3faPLV3TCQn+oAPT7f4uUW8wVXqGJ1NyW9bCvdz7TaytZ
	yOoDvCT+rDknSMscKkz9SygP2PI+MQa4xItAy/ngzFJnYCbQFjaO9Q7GroVJV+j7AHGh/HwnN39
	aNihTwl5jtahm3XVWoR0wwEsOq+dIuos+GQ4nYYGgO1FPM790Svbl+QMIwpCOZrxJQxcbe0Fj0u
	xSKZE9RCnowb4mSEW6fAQ==
X-Received: by 2002:a05:620a:448f:b0:939:fde0:a71b with SMTP id af79cd13be357-956248ca469mr3417450885a.0.1798476875867;
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
Received: from [127.0.1.1] (nat.dr01.bb.hop.net.rochester.edu. [128.151.150.104])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm2130065485a.19.2026.12.28.08.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
From: Xingjian Du <xingjian.du97@gmail.com>
To: Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@kernel.org>, 
 soc@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every
 CPU frequency change
Date: Mon, 28 Dec 2026 11:54:34 -0500
Message-ID: <20261228-reply-pxa2xx-pcmcia-13df5336f141@gmail.com>
In-Reply-To: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
 <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
Content-Transfer-Encoding: 7bit
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798476874; l=1187;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
 b=hwhm9PIWS+pYk7lsPyzAvbma65vzH+/aN6HJfRb1YiVfzAbtu/ykLbJYTjgJTn4RzVg6Xr/nl
 MOsixI4RRggBPghEHfXqxhU6LFlkI9Zk458/4+z3MSF/9Zoy9GAHcxD
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=

On Mon, Dec 28, 2026 at 06:05:50AM +0100, Dominik Brodowski wrote:
> Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
> instead?

Hi Dominik,

Unlike SA1100, PXA2xx PCMCIA wait states are timed by the memory bus
clock (CLK_MEMC, queried via clk_get_rate(skt->clk)), not the CPU core
frequency passed in freqs->new.

On PXA27x, the core frequency and CLK_MEMC are not 1:1: for example, the
312, 416, 520, and 624 MHz operating points all share a 208 MHz memory
bus, while 104, 156, and 208 MHz use 104 MHz. Passing freqs->new
directly into pxa2xx_mcxx_asst() would both miscalculate wait states and
overflow the 5-bit MCXX_ASST field (at 416 MHz with a 300 ns card, the
assert count wraps past 31 down to 10).

To avoid leaving a brief window of too-short strobes while scaling up
(between the clock change and CPUFREQ_POSTCHANGE), I plan in v2 to widen
the socket wait states to the safe hardware maximum (MCXX_MAX_TIMING)
during CPUFREQ_PRECHANGE when freqs->new > freqs->old, and then always
program the exact timings from clk_get_rate(skt->clk) during
CPUFREQ_POSTCHANGE. Does that approach look good to you?

Best regards,
Xingjian

