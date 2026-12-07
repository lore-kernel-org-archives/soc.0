Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610630;
	b=wMXnp7IHoZy//Auuw1+Mn5spiiOEAP+p0WY+8YfzaMWNovhnwWVEStPRcSsZlVWZOtwQ
	 9PXrMmUHQ1xI31mEFHssK6YKIMQX2xhFACPgVckKXRH4Tcv0cdH9vHheyNYzuaQy3Nd4N
	 n6hLPreV+95gY1XD1Q8dwWR1LBx+2n2cBVvQTfzcruwffkCUwKxWEvxdvAW2ch0oYGqPQ
	 L7MolvFOy6OVpsDHfh0YtGgDrvyvrhXWH227w+/TNUKhjK7qcEX5/6tvLvonI2pVhiqKl
	 KD2uQqycbJwnKJUTzCJTH9K9pKDxJvburHUc5Tk1U3x/CkANo0zVUv8NDcIqdp+5Qnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610630;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
	b=IKx7HPlp0xNu7aOuYoZFxtqiQ7cDXwzx0S/PLQ9DFYmxD3UhZKlFbnOtQXjYq5T9wCfe
	 44MdUgjOe7yGo6kseljbWYY/z2U++bbX/UpCtnNOL5pHcrh+TGs9iG445oC1l5p8NTzC3
	 h1Cts9L8iV49OVipB4nrGSqnZkS4oD22EbEqUqUTorbV3NcQ0q4j7OrNVkVMn0++775uQ
	 Fh6y4fSSbw3/C+t+mLHmHITFl9aMDr83hNvhVLJ4G42fYxHJO6gL6TNvZCYd4y1Vz+6Eu
	 x4gm+j6IwExuaWg7tH8xEDPCavse4O1l7sDqKCbtrNAntT+OJ9YAhZuHgI0G+xyvTpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXVVjg6H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDFA606A333
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 02:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXVVjg6H
Received: by smtp.kernel.org (Postfix)
	id 1C74A1F00A12; Mon,  7 Dec 2026 02:30:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610630;
	b=dENS756CxOb5ND4NrqoPRaEJTrWl+YDjH9L8anTZZ5wTb79FifX5tZyXmv5TwgQcZ7gd
	 yQcaqplnv9bhZv/ME2jRuJu/8xydUq/mAROMpdnwGfrF8eGO6FcnaCtIKFd3nD0RHlJfV
	 iDkAG1CUeN00OcIDCdmvq1ulO+vAJHiEJH4OUVUJgiD0+lNGT9FnPvPWQhBnEBEZwWn6L
	 iAWBwlOGUYZKrmVp7nZvsjbTV+ime/YBv29pU2WQ48wMDfYv6g8veKQVYbhuTUt0EiWX8
	 XPB6aANewrgZsg28dxPYoy7GwA2GTipKSIFx8HA/NzCa2dbi/NVARXbaihX265YUuHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
	b=UGNJWR2rCY4ULX5RO+XxuX99LTkh05Tnv2rBVIi9UCdDfLU7YOJ9XeOLaFQ99eqalCu3
	 fpHaN2285m/t5wa2f90559qVbh7kF8qt+9Sd18CyRo/Sk9nFiI3Bb28o4Qy3TKdesFycX
	 MSJIb8KG/rHuu+9RuWGhQQE4aipJkGNt9CpN/td5DrSPbnh55DjR05EMkM6nIlEefU5b+
	 pEeYLDN93HqZtk55XhyyPnr7B8tdvk33YPhZU/mHs3misT3CtAr2cbgCYJDsFExTQjt8l
	 bZSPO+JeAz08/7ZYvoB/2Wve/E9lmtRknqBVV2eyBs6KH3MzCBjNJBmVjHYPYHYNeVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXVVjg6H;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 825431F00936
	for <soc@kernel.org>; Mon,  7 Dec 2026 02:30:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXVVjg6H
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 825431F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1099801a12.2
        for <soc@kernel.org>; Sun, 06 Dec 2026 18:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610629; x=1797215429; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=xXVVjg6HPe/UpeLituUNtFeDsjJRVZJCKEbpnOtB4+nk7Vj1HtR8nxv83ZQgbKXfmj
         qY7793LZJOdKYFAvAOdygXa1qVYqBg7S0V6AHJSzfCbMmqKZayHQdviN8lLHDIIqf/lK
         vQsBY2hp4pJQAnr3ppaHRS5x1yP0/Zy23+aGEBYAUkLlaJvl4jBj6nGscbm5wTz9ohLA
         ftXn6Sem+7+4Kbt69ld7A+zYgfa2TjBv6r9z+Hh57qd8yrtW/N1UitYU0PLf5Tc5hnVA
         Up/CCeO00Yx3iNHKhUEmgKvAGHCGmxThr2MXZ+cEtbQ0usS9s4iKSQyvfMw5sfia63en
         SSyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610629; x=1797215429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=oM9mFbf7nce+PqIaWIoCljcxdq2X/cHsyqTiTpXeKvDUfxEX+X4hoZpGFKKVVykj+q
         QUYUA0aZlH3gXyeFVYV5lb/WTycJkCFNGALNu/xSzxYN1VtJyHnllrrAn9h/p5vf0T3z
         Ur/NrsYspTzFYkgrL3XAjwLSJTt03JATSDHXBAQJ7xMesj5BDzC8VnGOCBPreYV2mNmd
         NmjAHh7jpQKnxpHr7H4ttqv8OXTVKsjCTpgk5AYBL7KJY+92E0OyhigwVFl5YMpNFzio
         4A3wToiqnJ+pgVg61MGxWvnb5tCbrivXyA3CatCXn5f4AmLiBnzzLM+yplqMnn2nh+Gw
         zLJw==
X-Gm-Message-State: APuU4Z9/93MTa+ZFDkCmxYCXYu/WTmLTw81O8TdP9NE8EXwYegn/Xqhx
	0j2H/U9kzU2cwL9LbvpKuxKHYr8zsw33z//RylGJkOsSDFk/+M5n26z6
X-Gm-Gg: AZFdTZenfwYS6QHPRRU7BH7mmR2dC36yMFDTkTMmoC9nnfUXrAEm30BTKFbeWifwetT
	mSmjDvCocpZDR1DJDIXOY+qaTLSYAwTZLmEzKyqCeY7a3GxIkt143mVDQ8Iz/IFeqDbLkZGfrgc
	e3WrSLzhwnpJaQruVfZMY863Sgh8phpJq17PhUhp/hkOvj+W4KNeceOUKaWpKtNaTEbf6e1Xq2G
	OjWEO6F64WodF9DLjavLg6FgAUV4Gyb2Az4T2vW6Dd7bL4Ozk2NumMFBX6W8GFhccUaxtODDV1s
	KJ///Wf6GcaCDglTJ7NozJHAEkOFMBbChYJIRHi2Ac+XIoHebSHwBSp0AeVbKB+fHySlVmVYBR8
	HbLbci2OKYXPU5aL0FS5rDMlCuVqJw6HKj8cUlf5xBeFm6P8EJSYszQhgDi73nMIhk+IclZMdDw
	HBWyK7x/4QCys3Wta9QisaSJSD2l9J4WE4Is2WmEHq+IHNPhJKuxaN4K+VvFytaIElQa/uodcgY
	fDIP1oYRRLKBDLVH69qEjY673Z1TefAPqd+JjYGl0zG7Ie9y6dymFlYwC+UYs+Gg4a0Tnc8RPbZ
	bZvLJY0pfRmku3RB6fjI+94=
X-Received: by 2002:a05:6a20:e607:b0:3f8:f792:2373 with SMTP id adf61e73a8af0-41561e2efa0mr9195876637.48.1796610628675;
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce156d381basm180279a12.11.2026.12.06.18.30.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 10:30:19 +0800
Message-ID: <20261207023019.29732-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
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

Hi Arnd,

On Fri, Dec 4, 2026, at 11:46, Arnd Bergmann wrote:
> Yes, that is probably a good idea. I see that they have been contributing
> to the kernel in various places, but those patches seem to be mainly
> for the server chips and I don't know what their plans are for embedded.

Just a quick update on coordinating with Phytium: over the weekend I met
a low-level CPU engineer from Phytium (Ms. Zhang) who came to give a
technical talk at the embedded development competition.

She confirmed that Phytium's embedded kernel tree is currently still on
Linux 6.6, and welcomed the effort to upstream PE2204 support to mainline.
She also mentioned that she plans to speak with her manager on Monday
about coordinating and bringing this work to Phytium's open-source
platform as well.

If I get in touch with the relevant Phytium kernel maintainers, I will CC
them on future series.

Best regards,
Harry Bit
